require 'erb'
require 'kramdown'
require 'fileutils'

# Ensure site directory exists
FileUtils.mkdir_p('site')

# Load templates
layout = ERB.new(File.read('templates/layout.erb'))
post_template = ERB.new(File.read('templates/post.erb'))

# Read posts and convert to HTML
posts = Dir['posts/*.md'].map do |path|
  content = File.read(path)
  html = Kramdown::Document.new(content).to_html
  title = File.basename(path, '.md').gsub('_', ' ').capitalize
  { title: title, content: html }
end

# Generate post pages
posts.each do |post|
  html = post_template.result_with_hash(post)
  File.write("site/#{post[:title].downcase.gsub(' ', '_')}.html",
    layout.result_with_hash(content: html, title: post[:title]))
end

# Generate index page
index_content = posts.map do |p|
  "<li><a href='#{p[:title].downcase.gsub(' ', '_')}.html'>#{p[:title]}</a></li>"
end.join

index_html = layout.result_with_hash(
  title: 'My Personal Blog',
  content: "<ul>#{index_content}</ul>"
)

File.write('site/index.html', index_html)

puts '✅ Blog built successfully! Open site/index.html to view it.'
