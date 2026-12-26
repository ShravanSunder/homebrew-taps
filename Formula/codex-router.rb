class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 69d5b99831315858aded10d4eed33ae19b69828f
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.256/codex-router-v0.1.256-aarch64-apple-darwin.tar.gz"
  sha256 "2764d798e0a803c4e31ce3aa96b38329714b149e1cfbf832503802227b3a6573"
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
