class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 293bba907f87b67fe494959c1455acd8fb04ddb3
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.181/codex-router-v0.1.181-aarch64-apple-darwin.tar.gz"
  sha256 "da1af0a538ca23ec2a49cacfd6a1fbd419b50658e7c4752df2830892043db216"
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
