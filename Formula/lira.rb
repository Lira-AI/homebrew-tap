# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.0.7"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.0.7/lira-v1.0.7-aarch64-apple-darwin.tar.gz"
  sha256 "543de805bdadbc84c0bbaedf26b6a5faf1c956c6379255f31ba9a75d8e5fcc29"

  def install
    bin.install "lira"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
