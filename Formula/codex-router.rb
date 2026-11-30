class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: d7b848707c47be39558f05b09950fa5704a626ee
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.177/codex-router-v0.1.177-aarch64-apple-darwin.tar.gz"
  sha256 "ccb803e2e9836371ddcdd93fbe2a794bc57e908887abe4cfcc44ffc94fbe625d"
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
