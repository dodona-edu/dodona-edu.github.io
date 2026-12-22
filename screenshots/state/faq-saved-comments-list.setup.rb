# bin/rails runner screenshots/state/faq-saved-comments-list.setup.rb [nl]
#
# Saved comments of zeus for one exercise of course 11, each used a few times, plus
# comments that are not saved yet, for the saved-comments-list shot. Run it after
# course11-naming.setup.rb. Pass "nl" as the first argument for the Dutch pass.
# Everything it adds hangs on one submission of zeus whose code starts with the marker
# below, so the teardown can find it. Idempotent.

locale_nl = ARGV.first == 'nl'
marker = '# docs: saved-comments-list'

zeus = User.find(1)
course = Course.find(11)
exercise = course.activities.where(type: 'Exercise').order(:id).first

Submission.where(user: zeus, course: course).select { |s| s.code.start_with?(marker) }.each do |submission|
  Annotation.where(submission: submission).destroy_all
  submission.destroy!
end
SavedAnnotation.where(user: zeus, course: course).destroy_all

submission = Submission.create!(user: zeus, course: course, exercise: exercise, evaluate: false,
                                skip_rate_limit_check: true, code: "#{marker}\nprint(1)\nprint(2)\n")

saved = if locale_nl
          [
            ['Loop gebruiken', 'Je zou hier beter een loop gebruiken.', 3],
            ['Python 2 print', "Je hebt Python 2-notatie gebruikt. In Python 3 heeft de functie 'print' haakjes nodig.", 2],
            ['Duidelijke naam', 'Kies een naam die zegt wat deze variabele bevat.', 1]
          ]
        else
          [
            ['Loop required', 'You should use a loop here.', 3],
            ['Python 2 print', "You have used Python 2 notation. In Python 3 the 'print' function requires parentheses.", 2],
            ['Clear name', 'Choose a name that says what this variable contains.', 1]
          ]
        end

saved.each do |title, text, uses|
  comment = SavedAnnotation.create!(user: zeus, course: course, exercise: exercise, title: title, annotation_text: text)
  uses.times do
    Annotation.create!(user: zeus, submission: submission, line_nr: 1, annotation_text: text, saved_annotation: comment)
  end
end

Rails.cache.clear

puts "saved-comments-list: course #{course.id}, exercise #{exercise.id}"
