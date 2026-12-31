class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: d5187aa29d848ccaadc137348b9b79fbc672194f
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.287/codex-router-v0.1.287-aarch64-apple-darwin.tar.gz"
  sha256 "a138290fe4149ffe574c2fe2b4508e2f50fc82b9b0be11a95622ea40ead9d361"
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
