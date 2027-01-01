class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 97e4ffd129cab9b6689c2c403b5bd09a17095a6c
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.288/codex-router-v0.1.288-aarch64-apple-darwin.tar.gz"
  sha256 "8e6aff35e5b6c113d4c71133c13102a1694e0bd3d81ff2c4f38020ff387443b9"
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
