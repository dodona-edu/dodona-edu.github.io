# State scenario: faq-sign-in-and-security (setup)
#
# The "Sign-in and security" page of student 5 for the token and session shots: two API
# tokens, one of which has expired, and two browsers besides the one that captures. The
# profile page shot of novice 6 needs a clean list of sessions and its charts computed. A sign-in of the
# runner adds a session of its own, so run this again before every capture run.
users = User.where(id: [5, 6])
UserSession.where(user: users).delete_all
ApiToken.where(user: users).where.not("description LIKE 'Seeded token%'").destroy_all

student = User.find(5)
[['Mobile Safari, iOS', 3.hours, 1.day], ['Firefox, Windows', 20.hours, 1.day]].each do |device, last_visit, sign_in|
  UserSession.start!(user: student, device_name: device)
  student.user_sessions.last.update_columns(last_seen_at: last_visit.ago, created_at: sign_in.ago)
end

[['VS Code', 1.year.from_now, 2.hours, 1.hour], ['Script to download submissions', 1.day.ago, 14.months, 8.months]].each do |description, valid_until, created, last_use|
  token = ApiToken.create!(user: student, description: description)
  token.update_columns(valid_until: valid_until.to_date, created_at: created.ago, updated_at: last_use.ago)
end
Rails.cache.clear

# Without a job runner the charts on the profile page of novice 6 would say "Loading...".
# The results go in the cache, so the dev server needs caching (`bin/rails dev:cache`).
novice = User.find(6)
UpdatePunchcardMatrixJob.perform_now(user: novice, course: nil, timezone_name: novice.time_zone)
UpdateHeatmapMatrixJob.perform_now(user: novice, course: nil)
puts "student 5 has #{student.user_sessions.count} other browsers and #{student.api_tokens.count} API tokens (with the seeded one)"
