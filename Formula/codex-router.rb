class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 89fc33ceea3313c13864460a66d3b76e3078803c
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.255/codex-router-v0.1.255-aarch64-apple-darwin.tar.gz"
  sha256 "693f71019e928a27ea9685986e3ce81f4a791f5e0c2e9a382bd5ede434bed9c0"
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
