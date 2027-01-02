class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 7c9f688457ea0a07afee1af07ffeb429757d645e
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.292/codex-router-v0.1.292-aarch64-apple-darwin.tar.gz"
  sha256 "7f71fa76e253a446a9af18dcc50118d0dc55599b43f96e63911bc4221a0e7257"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "codex-router"
    bin.install "agent-collaboration"
    bin.install "agent-sessions"
  end

  test do
    assert_match "codex-router #{version}", shell_output("#{bin}/codex-router --version")
  end
end
