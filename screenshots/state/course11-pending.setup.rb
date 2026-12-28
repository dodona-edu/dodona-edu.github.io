# bin/rails runner screenshots/state/course11-pending.setup.rb
#
# The seeds leave course 11 without pending members, so the user-management
# shots miss the "Pending" tab. Adds the first three students who are not in the
# course as pending members. Idempotent: tops up to three.

course = Course.find(11)
missing = 3 - course.course_memberships.pending.count
if missing.positive?
  User.where(permission: :student).where.not(id: course.course_memberships.select(:user_id)).order(:id).limit(missing).each do |user|
    CourseMembership.create!(course: course, user: user, status: :pending)
  end
end

Rails.cache.clear
