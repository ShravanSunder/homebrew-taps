class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 2c9bde103a5dd393a966e16a6ad956de26ef6f86
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.284/codex-router-v0.1.284-aarch64-apple-darwin.tar.gz"
  sha256 "cf631e7ad803d7385d0121761a61972d0f9c74d9ff08b12fccd584a3d16ac9e6"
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
