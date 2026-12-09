class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: d2fa61761cbeaf23af0356abf8f458d2c92d8eb1
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.198/codex-router-v0.1.198-aarch64-apple-darwin.tar.gz"
  sha256 "2e7f5bf72073336ddd13c87085b1f4fc2300d4368be8cb8bc0e314427e94d3db"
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
