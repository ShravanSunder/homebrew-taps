class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: e03d2a7471ad29babb04187d08c6705a40bb1013
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.295/codex-router-v0.1.295-aarch64-apple-darwin.tar.gz"
  sha256 "487eba2ad033ddff12ffa82d30d79f49c784de2857f5f2a00d048b7f781cd827"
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
