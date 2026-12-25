#!/usr/bin/env ruby
# frozen_string_literal: true

# Checks each post's front matter against what the vLLM blog requires, so that a
# post published here can be submitted there unchanged.

require "date"
require "yaml"

errors = Dir["_posts/*"].sort.flat_map do |path|
  name = File.basename(path)
  next [] if name == ".gitkeep"
  next ["#{path}: name must be YYYY-MM-DD-slug.md"] unless name.match?(/\A\d{4}-\d{2}-\d{2}-[a-z0-9.-]+\.md\z/)

  header = File.read(path, encoding: "UTF-8")[/\A---[ \t]*\n(.*?)\n---[ \t]*$/m, 1]
  next ["#{path}: missing YAML front matter"] unless header

  meta = YAML.safe_load(header, permitted_classes: [Date, Time]) || {}
  found = %w[title author summary image].select { |key| meta[key].to_s.strip.empty? }
                                         .map { |key| "#{path}: missing `#{key}`" }
  length = meta["summary"].to_s.strip.length
  found << "#{path}: `summary` has #{length} characters; the limit is 240" if length > 240
  image = meta["image"].to_s.strip
  unless image.empty? || (image.start_with?("/assets/") && File.file?(image.delete_prefix("/")))
    found << "#{path}: `image` must name an existing file under /assets/"
  end
  found
end

abort errors.join("\n") if errors.any?
puts "Post front matter is valid."
