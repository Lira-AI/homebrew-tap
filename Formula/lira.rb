# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.0.3"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.0.3/lira-v1.0.3-aarch64-apple-darwin.tar.gz"
  sha256 "4638f943289258d06aacddbfbeb809d6c86f8f9c2ef9f6d717cafe0f2e9a06e5"

  def install
    bin.install "lira"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
