class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: a368d1f0cf11c870203d800ea89aa2976b87a274
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.238/codex-router-v0.1.238-aarch64-apple-darwin.tar.gz"
  sha256 "deaca754b426d7387e23810ae0ed9f53b8853ef1a0e2fbb164be5ccea897c47f"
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
