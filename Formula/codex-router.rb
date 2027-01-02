class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 4a07569c12fa425b52993f8b92dc84a56db22023
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.293/codex-router-v0.1.293-aarch64-apple-darwin.tar.gz"
  sha256 "a2ae608b8033eb0738523c2f0bbe82a2e23fcb2658932e61dc1d77f02839332e"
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
