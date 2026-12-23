class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 30f7b47d03fef22f07aeed36efe375cfedf32bf5
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.253/codex-router-v0.1.253-aarch64-apple-darwin.tar.gz"
  sha256 "25d1f4a9a5e32174116eaa8cfe68fcf15d0f7fc6acfb3118966b2148058207c2"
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
