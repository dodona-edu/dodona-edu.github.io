# State for the flashcard shots (references/exercise-description/widgets): a reading
# activity with a fixed id whose Markdown description holds one flashcard directive,
# plus the widget file description/card.yaml, written into the repository directory
# on disk. No existing activity is touched.
require 'fileutils'

ID = 1_000_021_001
repo = Repository.find_by!(path: 'example-exercises')

page = ContentPage.find_by(id: ID)
abort "flashcard: activity #{ID} exists at #{page.path}, not docs-shots/flashcard" if page && page.path != 'docs-shots/flashcard'
if page.nil?
  page = ContentPage.new(
    id: ID, repository: repo, path: 'docs-shots/flashcard',
    names: { 'en' => 'Flashcard', 'nl' => 'Flashcard' },
    access: 'public', status: 'ok', draft: false,
    description_format: 'md', description_languages: %w[en nl], sandbox_files: []
  )
  page.save!(validate: false)
  # The id is generated on create; pin it so the manifest URL stays stable.
  ContentPage.where(id: page.id).update_all(id: ID)
  page = ContentPage.find(ID)
end

dir = page.full_path + Activity::DESCRIPTION_DIR
FileUtils.mkdir_p(dir)
File.write(dir + 'card.yaml', <<~YAML)
  version: 1
  type: flashcard
  id: capital
  front:
    en: What is the capital of Belgium?
    nl: Wat is de hoofdstad van België?
  back:
    en: Brussels
    nl: Brussel
YAML
%w[en nl].each { |lang| File.write(dir + "description.#{lang}.md", %(::widget{src="card.yaml"}\n)) }

Rails.cache.clear
puts "flashcard: activity #{page.id} at #{page.full_path}"
