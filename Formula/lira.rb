# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "AI terminal client for Lira task agents"
  homepage "https://lira-ai.com"
  version "2.0.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/2.0.0/lira-v2.0.0-aarch64-apple-darwin.tar.gz"
  sha256 "456a94c7aa2c9c59872d9493b70bc92633f305101a9f3ace4bbadcdf5cdd9536"

  def install
    bin.install "lira", "lira-teleport"
  end

  test do
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
