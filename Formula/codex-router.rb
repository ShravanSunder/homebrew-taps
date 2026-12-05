class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 6766fecb1dd175a9979401e2e862b313edbb6122
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.180/codex-router-v0.1.180-aarch64-apple-darwin.tar.gz"
  sha256 "fc7b410c61bcabeb22ff2ad827010ac997eb598cb100973a815c1c27841ae125"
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
