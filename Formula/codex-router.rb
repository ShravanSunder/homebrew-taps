class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: d304b610229ad79fb26dedadd57767abb1473f00
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.258/codex-router-v0.1.258-aarch64-apple-darwin.tar.gz"
  sha256 "842b7f6f5686b4f521e5ec7229c91e79c041effac1c7c57e6e2e76ffd2aba1e1"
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
