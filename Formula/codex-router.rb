class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: f73d15a5347a4b5d48d941f019c6055da186ae99
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.283/codex-router-v0.1.283-aarch64-apple-darwin.tar.gz"
  sha256 "a6267b1426ea8d19f88956426572bb9a884479f567875cb046e7a6524565d0cd"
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
