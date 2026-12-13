# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.1.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.1.0/lira-v1.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "d391b39a335fccca25f76afd6053e01177459d344b9f30fe1c24191c7432e7ea"

  def install
    bin.install "lira", "lira-teleport"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
