class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 1d320d3fd4204efd05badc145f21e0deb0de8b28
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.286/codex-router-v0.1.286-aarch64-apple-darwin.tar.gz"
  sha256 "1ecc51c0e7051ea3683af0f82c567c15d14976418c2d96c7e1ef61360920fa35"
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
