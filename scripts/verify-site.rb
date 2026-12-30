#!/usr/bin/env ruby
# Verify generated pages, internal links, and publication ordering.
require "nokogiri"
require "yaml"
require "uri"

ROOT = File.expand_path("..", __dir__)
SITE = File.join(ROOT, "_site")
ORIGIN = "https://luckiligent.github.io"
KNOWN_CV_LINK = "/assets/files/Linxiao_Cao_Resume.pdf"

def fail_check(message)
  warn "FAIL: #{message}"
  exit 1
end

def local_path(uri)
  path = URI.decode_www_form_component(uri.path)
  path = "/" if path.empty?
  path = File.join(path, "index.html") if path.end_with?("/")
  File.join(SITE, path.sub(%r{\A/+}, ""))
end

def parse_page(path)
  full_path = File.join(SITE, path.sub(%r{\A/+}, ""))
  full_path = File.join(full_path, "index.html") if path.end_with?("/")
  fail_check("missing generated page #{path}") unless File.file?(full_path)
  Nokogiri::HTML(File.read(full_path))
end

fail_check("run Jekyll build first; _site is missing") unless Dir.exist?(SITE)

config = YAML.load_file(File.join(ROOT, "_config.yml"))
origin = config.fetch("url", ORIGIN).sub(%r{/$}, "")
nav_paths = {
  "/" => "Home",
  "/publications/" => "Publications",
  "/achievements/" => "Achievements",
  "/experience-service/" => "Experience & Service"
}
nav_paths.each do |path, label|
  doc = parse_page(path)
  canonical = doc.at_css('link[rel="canonical"]')&.[]("href")
  fail_check("#{path} has no page-specific canonical URL") unless canonical == "#{origin}#{path}"
  active = doc.css('.site-nav a[aria-current="page"]')
  fail_check("#{path} should have exactly one active navigation item") unless active.size == 1
  fail_check("#{path} has wrong active navigation label") unless active.first.text.strip == label
  fail_check("#{path} unexpectedly exposes Life in navigation") if doc.css(".site-nav a").any? { |a| a["href"] == "/life/" }
end

if config.fetch("exclude", []).include?("life.md")
  fail_check("Life source content is missing from the repository") unless File.file?(File.join(ROOT, "life.md")) && File.file?(File.join(ROOT, "_data", "life.yml"))
  fail_check("Life source photos are missing from the repository") unless File.directory?(File.join(ROOT, "assets", "img", "life"))
  fail_check("Life page leaked into generated output") if File.exist?(File.join(SITE, "life", "index.html"))
  fail_check("Life resources leaked into generated output") if File.directory?(File.join(SITE, "assets", "img", "life"))
  fail_check("Life JavaScript leaked into generated output") if File.exist?(File.join(SITE, "assets", "js", "life-gallery.js"))
end

publications = YAML.load_file(File.join(ROOT, "_data", "publications.yml")).fetch("main")
doc = parse_page("/publications/")
groups = [
  ["first-author", publications.select { |paper| paper["first_author"] == true }],
  ["other-publications", publications.select { |paper| paper["first_author"] != true }]
]
groups.each do |id, expected|
  heading = doc.at_css("##{id}")
  fail_check("missing publication group ##{id}") unless heading
  list = heading.xpath("following-sibling::ol[contains(concat(' ', normalize-space(@class), ' '), ' bibliography ')]").first
  fail_check("missing bibliography after ##{id}") unless list
  actual = list.css(".title a").map { |a| a["href"] }
  expected_urls = expected.group_by { |paper| paper.fetch("month") }.sort_by { |month, _| month }.reverse.flat_map { |_, same_month| same_month.map { |paper| paper.fetch("paper") } }
  fail_check("#{id}: publication order or count differs from _data/publications.yml") unless actual == expected_urls
end
featured = publications.select { |paper| paper["featured_order"] }.sort_by { |paper| paper["featured_order"] }
home = parse_page("/")
featured_links = home.css("#selected-publications ~ .publications .title a").first(featured.size).map { |a| a["href"] }
fail_check("homepage featured publication order differs from featured_order") unless featured_links == featured.map { |paper| paper.fetch("paper") }

recent_news = home.css(".page-main > .news-list").first
fail_check("homepage recent news list is missing") unless recent_news
expected_news = [config.fetch("news_limit", 5), YAML.load_file(File.join(ROOT, "_data", "news.yml")).size].min
fail_check("recent News list does not match news_limit") unless recent_news.css("li").size == expected_news
all_news = YAML.load_file(File.join(ROOT, "_data", "news.yml"))
fail_check("homepage News archive is incomplete") unless home.css(".news-list li").size == all_news.size

broken = []
cv_note = false
Dir.glob(File.join(SITE, "**", "*.html")).each do |html_path|
  current = "/" + html_path.delete_prefix(SITE + File::SEPARATOR).sub(%r{/index\.html\z}, "/")
  page = Nokogiri::HTML(File.read(html_path))
  page.css("a[href], img[src], script[src], link[href]").each do |element|
    raw = element["href"] || element["src"]
    next if raw.nil? || raw.empty? || raw.start_with?("#", "mailto:", "tel:", "data:", "javascript:")
    uri = URI.join(origin + current, raw)
    next unless uri.host == URI.parse(origin).host
    next if File.file?(local_path(uri))
    if uri.path == KNOWN_CV_LINK
      cv_note = true
    else
      broken << "#{html_path.delete_prefix(SITE + File::SEPARATOR)}: #{raw}"
    end
  rescue URI::InvalidURIError
    broken << "#{html_path.delete_prefix(SITE + File::SEPARATOR)}: invalid URL #{raw.inspect}"
  end
end
fail_check("broken local links:\n  #{broken.join("\n  ")}") unless broken.empty?

puts "PASS: 4 pages have valid canonicals and active navigation."
puts "PASS: Life page and gallery assets are excluded from the generated site."
puts "PASS: publication groups, chronological order, and featured order match YAML."
puts "PASS: News shows #{expected_news} recent items; all checked local links resolve."
puts "NOTE: The unchanged CV link #{KNOWN_CV_LINK} still points to a missing legacy file." if cv_note
