# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.1.4"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.1.4/lira-v1.1.4-aarch64-apple-darwin.tar.gz"
  sha256 "c404502fa6dcb6b1c80cf37ea397977e05bfffbfd682276010fce006e75fd321"

  def install
    bin.install "lira", "lira-teleport"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
