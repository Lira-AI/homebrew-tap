# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.2.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.2.0/lira-v1.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "d7aad7db0d5573a9f09b2e84bbde954f4b9050e1f2319a3d095f4b2a17b29ee5"

  def install
    bin.install "lira", "lira-teleport"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
