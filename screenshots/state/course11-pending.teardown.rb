# bin/rails runner screenshots/state/course11-pending.teardown.rb
#
# Removes the pending members added by course11-pending.setup.rb, restoring
# course 11 to zero pending members. Idempotent.

CourseMembership.where(course_id: 11, status: :pending).destroy_all

Rails.cache.clear
