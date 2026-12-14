# typed: strict
# frozen_string_literal: true

# Lira AI terminal client.
class Lira < Formula
  desc "Lira Cloud connector for Pi, OpenCode and T3 Code"
  homepage "https://lira-ai.com"
  version "2.1.0"

  depends_on :macos
  depends_on arch: :arm64

  url "https://api.lira-ai.com/download/cli/2.1.0/lira-v2.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "33c2c3d53f795dab019ec6ee631cab52bc23ca61a932c1e3d9946ddcc313a0b7"

  def install
    bin.install "lira", "lira-teleport"
    pkgshare.install "integrations"
  end

  def caveats
    <<~EOS
      Lira 2 replaces the standalone TUI. Run lira login to connect.
      Run lira login and lira setup to configure trusted integrations.
      OpenCode: configure lira mcp as a local MCP server.
      T3 Code: configure #{opt_bin}/lira with argument acp.
      Setup guides: #{opt_prefix}/share/lira/integrations/
    EOS
  end

  test do
    assert_path_exists pkgshare/"integrations/pi/lira.ts"
    system bin/"lira", "mcp", "--help"
    system bin/"lira", "acp", "--help"
    assert_equal "lira #{version}", shell_output("#{bin}/lira --version").strip
  end
end
