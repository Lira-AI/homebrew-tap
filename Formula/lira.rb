# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "Terminal client for Lira cloud tasks"
  homepage "https://lira-ai.com"
  version "2.12.3"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/2.12.3/lira-v2.12.3-aarch64-apple-darwin.tar.gz"
  sha256 "68863c4ca15f912082606ea9ce31b0193440fb5ad4a71cc2fb4c50e0e32903bd"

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
