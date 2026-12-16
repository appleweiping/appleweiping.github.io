#!/usr/bin/env ruby
# frozen_string_literal: true

ENV["MT_NO_PLUGINS"] = "1"

require "fileutils"
require "json"
require "minitest/autorun"
require "open3"
require "tmpdir"

class GenerateLegacyRedirectsTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)
  SCRIPT = File.join(ROOT, "bin/generate_legacy_redirects.rb")

  def test_generates_clean_english_redirect_set
    Dir.mktmpdir("legacy-redirect-fixture") do |temporary_directory|
      destination = File.join(temporary_directory, "_site")
      cv_pdf = File.join(destination, "assets/pdf/Weiping_Yan_CV.pdf")
      FileUtils.mkdir_p(File.dirname(cv_pdf))
      File.binwrite(cv_pdf, "%PDF-1.4\nen fixture\n%%EOF\n")

      stdout, stderr, status = Open3.capture3(
        "ruby",
        SCRIPT,
        "--root",
        ROOT,
        "--destination",
        destination,
        "--cv-pdf",
        "/assets/pdf/Weiping_Yan_CV.pdf"
      )

      assert status.success?, "#{stdout}\n#{stderr}"
      assert_redirect(destination, "research/index.html", "/publications/")
      assert_redirect(destination, "resume.html", "/cv/")
      assert_redirect(destination, "resume/print/index.html", "/assets/pdf/Weiping_Yan_CV.pdf")
      assert_redirect(destination, "repositories/catalog/index.html", "/repositories/")
      assert_redirect(destination, "zh/index.html", "/")
      assert_redirect(destination, "ja/index.html", "/")
      assert_equal File.binread(cv_pdf), File.binread(File.join(destination, "resume.pdf"))
    end
  end

  private

  def assert_redirect(destination, relative_path, target)
    html = File.read(File.join(destination, relative_path), encoding: "UTF-8")
    assert_includes html, %(<link rel="canonical" href="https://appleweiping.github.io#{target}">)
    assert_includes html, %(<meta http-equiv="refresh" content="0; url=#{target}">)
    assert_includes html, %(window.location.replace(#{target.to_json});)
  end
end
