class CodexRouter < Formula
  desc "Local account and quota router for Codex CLI"
  homepage "https://github.com/ShravanSunder/codex-router"
  # Source commit: 0e039a1ace96ee897de6752e1e1af5ecfa8a5ba1
  url "https://github.com/ShravanSunder/codex-router/releases/download/v0.1.282/codex-router-v0.1.282-aarch64-apple-darwin.tar.gz"
  sha256 "213cd8c1954eb24a2e1d63af2d8cc0881ff7673308989a715dd780be28c19c81"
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
