class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: f67bfd75139beaa69de20f2b656f2cdd07e901e7
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.294/codex-router-v0.1.294-aarch64-apple-darwin.tar.gz"
  sha256 "f628b47575be9ee9f956b72dc92f885f76a7a0bd642211493876fa91cec64a76"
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
