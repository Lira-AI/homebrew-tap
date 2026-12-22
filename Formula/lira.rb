# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "Terminal client for Lira cloud tasks"
  homepage "https://lira-ai.com"
  version "2.13.6"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/2.13.6/lira-v2.13.6-aarch64-apple-darwin.tar.gz"
  sha256 "df098991f44025d372f9eb37e0e79cb7464d28531b3a04e7ff96402a56350623"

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
