class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 8e2a3f12d2a38db3d9c75096604437bbb7c88454
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.154/codex-router-v0.1.154-aarch64-apple-darwin.tar.gz"
  sha256 "099977ee8c60487632edb34ec659b47f7117fee9bde33ceecb14b031b22f2796"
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
