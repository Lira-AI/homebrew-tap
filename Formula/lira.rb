# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "Terminal client for Lira cloud tasks"
  homepage "https://lira-ai.com"
  version "2.25.1"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/2.25.1/lira-v2.25.1-aarch64-apple-darwin.tar.gz"
  sha256 "59eadfd25cf47377dca6b0c766dd2d40a1889def98f5fd315cee575a5950039b"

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
