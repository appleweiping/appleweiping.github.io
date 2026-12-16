#!/usr/bin/env ruby
# frozen_string_literal: true

require "cgi"
require "fileutils"
require "json"
require "optparse"
require "pathname"
require "yaml"

module LegacyRedirects
  class Error < StandardError; end

  STATIC_REDIRECTS = {
    "resume.html" => "/cv/",
    "resume/index.html" => "/cv/",
    "resume/print/index.html" => "/assets/pdf/Weiping_Yan_CV.pdf",
    "research/index.html" => "/publications/",
    "works/index.html" => "/projects/",
    "cabinet/index.html" => "/projects/",
    "repositories/catalog/index.html" => "/repositories/",
    "zh/index.html" => "/",
    "zh/cv/index.html" => "/cv/",
    "zh/projects/index.html" => "/projects/",
    "zh/publications/index.html" => "/publications/",
    "zh/repositories/index.html" => "/repositories/",
    "ja/index.html" => "/",
    "ja/cv/index.html" => "/cv/",
    "ja/projects/index.html" => "/projects/",
    "ja/publications/index.html" => "/publications/",
    "ja/repositories/index.html" => "/repositories/"
  }.freeze

  class Generator
    def initialize(root:, destination:, site_url: nil, baseurl: nil, cv_pdf: nil)
      @root = Pathname(root).expand_path
      @destination = Pathname(destination).expand_path
      config_path = @root.join("_config.yml")
      config = config_path.file? ? (YAML.safe_load(config_path.read(encoding: "UTF-8"), aliases: false) || {}) : {}
      @site_url = (site_url || config["url"] || "https://appleweiping.github.io").to_s.sub(%r{/+\z}, "")
      @baseurl = (baseurl.nil? ? config["baseurl"] : baseurl).to_s.sub(%r{/+\z}, "")
      @cv_pdf = cv_pdf || "/assets/pdf/Weiping_Yan_CV.pdf"
    end

    def run
      raise Error, "destination directory does not exist: #{@destination}" unless @destination.directory?

      written = 0
      STATIC_REDIRECTS.each do |relative_source, target|
        target_path = (relative_source == "resume/print/index.html") ? @cv_pdf : target
        output = @destination.join(relative_source)
        next if output.file?

        FileUtils.mkdir_p(output.dirname)
        output.write(render_redirect(target_path), encoding: "UTF-8")
        written += 1
      end

      pdf_source = @destination.join(@cv_pdf.delete_prefix("/"))
      if pdf_source.file?
        resume_alias = @destination.join("resume.pdf")
        FileUtils.cp(pdf_source, resume_alias)
        written += 1
      end

      written
    end

    private

    def render_redirect(target)
      prefixed = "#{@baseurl}#{target}"
      canonical = "#{@site_url}#{prefixed}"
      escaped_target = CGI.escapeHTML(prefixed)
      escaped_canonical = CGI.escapeHTML(canonical)

      <<~HTML
        <!DOCTYPE html>
        <html lang="en">
          <head>
            <meta charset="utf-8">
            <title>Page moved | Weiping Yan</title>
            <meta name="robots" content="noindex">
            <link rel="canonical" href="#{escaped_canonical}">
            <meta http-equiv="refresh" content="0; url=#{escaped_target}">
            <script>window.location.replace(#{prefixed.to_json});</script>
          </head>
          <body>
            <p>This page has moved to <a href="#{escaped_target}">#{escaped_target}</a>.</p>
          </body>
        </html>
      HTML
    end
  end
end

if $PROGRAM_NAME == __FILE__
  options = {
    root: File.expand_path("..", __dir__),
    destination: nil,
    site_url: nil,
    baseurl: nil,
    cv_pdf: nil
  }

  OptionParser.new do |parser|
    parser.banner = "Usage: ruby bin/generate_legacy_redirects.rb [options]"
    parser.on("--root PATH", "Repository root") { |v| options[:root] = v }
    parser.on("--destination PATH", "Built site directory") { |v| options[:destination] = v }
    parser.on("--site-url URL", "Canonical site origin") { |v| options[:site_url] = v }
    parser.on("--baseurl PATH", "Site baseurl") { |v| options[:baseurl] = v }
    parser.on("--cv-pdf PATH", "Canonical CV PDF path") { |v| options[:cv_pdf] = v }
  end.parse!

  destination = options[:destination] || File.join(options[:root], "_site")
  begin
    count = LegacyRedirects::Generator.new(
      root: options[:root],
      destination: destination,
      site_url: options[:site_url],
      baseurl: options[:baseurl],
      cv_pdf: options[:cv_pdf]
    ).run
    puts "Generated #{count} legacy redirect and alias files."
  rescue LegacyRedirects::Error => e
    warn "Legacy redirect generation failed: #{e.message}"
    exit 1
  end
end
