# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.0.4"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.0.4/lira-v1.0.4-aarch64-apple-darwin.tar.gz"
  sha256 "ea2d97ba695cb46dfe511971953a121e38173c21af61d2097ca67937e230b4f3"

  def install
    bin.install "lira"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
