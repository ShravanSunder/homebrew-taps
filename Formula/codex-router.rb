class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: e47a2bf8152a3b6d7cb9e0ca5aea6ba35a07108b
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.176/codex-router-v0.1.176-aarch64-apple-darwin.tar.gz"
  sha256 "8b0c9a65e101a063a0098e46738252b79fe22dff98f71e69e7a620aa89410cde"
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
