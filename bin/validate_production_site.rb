#!/usr/bin/env ruby
# frozen_string_literal: true

require "digest"
require "nokogiri"
require "optparse"
require "pathname"
require "yaml"

options = {
  root: File.expand_path("..", __dir__),
  destination: nil
}

OptionParser.new do |parser|
  parser.banner = "Usage: ruby bin/validate_production_site.rb [options]"
  parser.on("--root PATH", "Repository root") { |value| options[:root] = File.expand_path(value) }
  parser.on("--destination PATH", "Built site directory (default: ROOT/_site)") { |value| options[:destination] = File.expand_path(value) }
end.parse!

root = Pathname(options.fetch(:root)).expand_path
destination = Pathname(options[:destination] || root.join("_site")).expand_path
errors = []

unless destination.directory?
  warn "Production site validation failed: destination does not exist: #{destination}"
  exit 1
end

def output_path(destination, route)
  relative = route.delete_prefix("/")
  return destination.join("index.html") if relative.empty?
  return destination.join(relative, "index.html") if route.end_with?("/")

  destination.join(relative)
end

REQUIRED_ROUTES = %w[
  /
  /publications/
  /projects/
  /repositories/
  /cv/
  /news/
  /404.html
].freeze

EXPECTED_PROJECT_SLUGS = %w[
  aletheia
  euporia
  oneiros
  eurynome
  moirai
  cadence
  verias
  prism
  spectra
  strata
  tiderec
  tglrec
  casdrec
  lustre
  gamut
  craft
  temporac
  alter
].freeze

FORBIDDEN_STRINGS = [
  "The Chinese University of Hong Kong, Shenzhen",
  "Eastern Institute of Technology",
  "Zhangjiang",
  "Veylora",
  "MIT OpenCourseWare",
  "Shanghai Foreign Language School",
  "Honours Programme Bachelor",
  "Submitted to",
  "under review",
  "link pending",
  "OAM-GA",
  "RACER-T",
  "blockverse",
  "hungry-fin",
  "acecue"
].freeze

REQUIRED_ROUTES.each do |route|
  path = output_path(destination, route)
  errors << "missing required route #{route} (#{path})" unless path.file? && path.size.positive?
end

EXPECTED_PROJECT_SLUGS.each do |slug|
  route = "/projects/#{slug}/"
  path = output_path(destination, route)
  errors << "missing project page #{route}" unless path.file? && path.size.positive?
end

%w[404.html sitemap.xml robots.txt feed.xml].each do |relative|
  path = destination.join(relative)
  errors << "missing or empty required output /#{relative}" unless path.file? && path.size.positive?
end

%w[assets/pdf/Weiping_Yan_CV_en.pdf assets/pdf/Weiping_Yan_CV.pdf resume.pdf].each do |relative|
  path = destination.join(relative)
  if !path.file? || !path.size.positive?
    errors << "missing or empty required PDF /#{relative}"
  elsif !path.binread(5).start_with?("%PDF-")
    errors << "/#{relative} does not have a PDF signature"
  end
end

en_pdf = destination.join("assets/pdf/Weiping_Yan_CV_en.pdf")
compat_pdf = destination.join("assets/pdf/Weiping_Yan_CV.pdf")
resume_pdf = destination.join("resume.pdf")
if en_pdf.file? && compat_pdf.file? && Digest::SHA256.file(en_pdf).hexdigest != Digest::SHA256.file(compat_pdf).hexdigest
  errors << "Weiping_Yan_CV.pdf must match Weiping_Yan_CV_en.pdf"
end
if compat_pdf.file? && resume_pdf.file? && Digest::SHA256.file(compat_pdf).hexdigest != Digest::SHA256.file(resume_pdf).hexdigest
  errors << "resume.pdf must match Weiping_Yan_CV.pdf"
end

home_path = output_path(destination, "/")
if home_path.file?
  doc = Nokogiri::HTML5(home_path.read(encoding: "UTF-8"))
  nav_links = doc.css("#navbarNav a.nav-link").map { |n| n.text.strip.downcase.sub(/\s*\(current\)\z/, "") }.reject(&:empty?)
  expected_nav = %w[about publications projects repositories cv]
  errors << "unexpected navbar links #{nav_links.inspect}, expected #{expected_nav.inspect}" unless nav_links == expected_nav
end

html_files = Dir.glob(destination.join("**/*.html").to_s)
html_files.each do |html_file|
  rel = Pathname(html_file).relative_path_from(destination).to_s
  content = File.read(html_file, encoding: "UTF-8")
  doc = Nokogiri::HTML5(content)

  nested_anchors = doc.css("a a")
  errors << "#{rel}: contains nested <a> tags" unless nested_anchors.empty?

  visible_text = doc.text
  FORBIDDEN_STRINGS.each do |forbidden|
    if visible_text.downcase.include?(forbidden.downcase)
      errors << "#{rel}: contains forbidden string #{forbidden.inspect}"
    end
  end
end

if errors.any?
  warn "Production site validation failed (#{errors.length} error(s)):"
  errors.each { |err| warn "  - #{err}" }
  exit 1
end

puts "Production site validation passed (#{html_files.length} HTML files verified)."
