class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 8a368e34b6520ba71525684a9d39d7e1bf7d1143
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.232/codex-router-v0.1.232-aarch64-apple-darwin.tar.gz"
  sha256 "bf252eedef10e910465f82a34f2d418aa4f954a20f5e2cc7b9b221c8d7267709"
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
