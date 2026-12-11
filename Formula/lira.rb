# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.0.9"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.0.9/lira-v1.0.9-aarch64-apple-darwin.tar.gz"
  sha256 "f8e8c2667ae610ee3f43d57708b09def88f3e4c5b79fe8493dfb8ccf1060cf6c"

  def install
    bin.install "lira"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
