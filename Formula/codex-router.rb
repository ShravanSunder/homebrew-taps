class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 43cb9f7dc3d73ea64dad5c0338fa5fe79a673bbe
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.202/codex-router-v0.1.202-aarch64-apple-darwin.tar.gz"
  sha256 "66e5b5cb17dd2221dc9501ffd75f225b834c0c04dfa1d70df794d6ac96d04ea8"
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
