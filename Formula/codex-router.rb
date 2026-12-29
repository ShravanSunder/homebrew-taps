class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: beec085d414b98cf5d156a2556fa050b6e56962c
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.281/codex-router-v0.1.281-aarch64-apple-darwin.tar.gz"
  sha256 "63d30872f958d35a2242e3694ac4341d429cdd79b97eea567d7c23db503ced2d"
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
