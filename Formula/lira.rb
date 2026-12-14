# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.1.2"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.1.2/lira-v1.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "8cc81df0116a003b56044916e9bb9a15c5e06e60821ab81dde60090093813fea"

  def install
    bin.install "lira", "lira-teleport"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
