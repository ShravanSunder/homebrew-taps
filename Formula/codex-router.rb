class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: dda9ceabb39e22f404d32cafca5461796f718598
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.254/codex-router-v0.1.254-aarch64-apple-darwin.tar.gz"
  sha256 "1fccef06f9d09ecc598551b9bd80c8cd35bcc6bc31766c80d125867b58984d56"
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
