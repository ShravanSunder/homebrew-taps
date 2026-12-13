class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: ce3c9b95d58ed6588c87fcaa5e01828d6d30db8d
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.212/codex-router-v0.1.212-aarch64-apple-darwin.tar.gz"
  sha256 "b95b80736624d6a0a21b1efe1c76eacacdf9c0934fb5407d65310138a39bfecc"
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
