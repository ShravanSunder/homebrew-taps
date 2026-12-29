class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 11c20a39ffddc51dc2bb1df68886046cee242b37
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.279/codex-router-v0.1.279-aarch64-apple-darwin.tar.gz"
  sha256 "355eb1c3270eec94f026f8a1c2cb4da7de02f474a947dcda171e35ad1c8364ee"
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
