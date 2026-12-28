# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "Terminal client for Lira cloud tasks"
  homepage "https://lira-ai.com"
  version "2.17.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/2.17.0/lira-v2.17.0-aarch64-apple-darwin.tar.gz"
  sha256 "a4899df4f808e953a17f3117a7a928b20561ba1fe078c599ee00638fac532dc5"

  def install
    libexec.install "lira", "lira-teleport", "lira-computer"
    bin.install_symlink libexec/"lira", libexec/"lira-teleport"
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
