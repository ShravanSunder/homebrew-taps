class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 9f6111c1c085bd87b8afd4535fe37011008f3d9c
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.233/codex-router-v0.1.233-aarch64-apple-darwin.tar.gz"
  sha256 "b4b4df2981fdb5873f6d37485d6ee15cf60c7fa77eed46565892634db721ccdf"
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
