# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "1.0.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/1.0.0/lira-v1.0.0-aarch64-apple-darwin.tar.gz"
  sha256 "d7ac45c21f66759e9b5c75f2b45c4766da3ecf1a404e934b1c08dae80325f175"

  def install
    bin.install "lira"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
