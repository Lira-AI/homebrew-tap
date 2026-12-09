# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.0.2"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.0.2/lira-v1.0.2-aarch64-apple-darwin.tar.gz"
  sha256 "4b992c529cf55526f5f63c979a39479295805c8ada41c0f45fdc42c75eb96fe1"

  def install
    bin.install "lira"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
