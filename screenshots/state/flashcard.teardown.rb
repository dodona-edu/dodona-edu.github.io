# Undo flashcard.setup.rb: the throwaway reading activity and its directory on disk.
require 'fileutils'

ID = 1_000_021_001
page = ContentPage.find_by(id: ID)
if page&.path == 'docs-shots/flashcard'
  discards = "/tmp/flashcard-shots-discards/#{Time.now.to_i}"
  FileUtils.mkdir_p(discards)
  FileUtils.mv(page.full_path, discards) if page.full_path.exist?
  page.delete
end

Rails.cache.clear
puts 'flashcard: torn down'
