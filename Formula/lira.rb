# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "Terminal client for Lira cloud tasks"
  homepage "https://lira-ai.com"
  version "2.4.1"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/2.4.1/lira-v2.4.1-aarch64-apple-darwin.tar.gz"
  sha256 "86627d350f03364183d34701423166886c84a21a00865c96b2b095be64505910"

  def install
    bin.install "lira", "lira-teleport"
  end

  def caveats
    <<~EOS
      Run lira login to sign in, then lira to open your cloud tasks.
    EOS
  end

  test do
    system bin/"lira", "task", "--help"
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
