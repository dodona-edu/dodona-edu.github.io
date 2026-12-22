# bin/rails runner screenshots/state/faq-saved-comments-list.teardown.rb
#
# Removes what faq-saved-comments-list.setup.rb added. Idempotent.

zeus = User.find(1)
course = Course.find(11)

Submission.where(user: zeus, course: course).select { |s| s.code.start_with?('# docs: saved-comments-list') }.each do |submission|
  Annotation.where(submission: submission).destroy_all
  submission.destroy!
end
SavedAnnotation.where(user: zeus, course: course).destroy_all

Rails.cache.clear
