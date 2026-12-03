class GitSc < Formula
  desc "AI-powered smart commit message generator for coding agents"
  homepage "https://github.com/owayo/git-smart-commit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.102/git-sc-aarch64-apple-darwin.tar.gz"
      sha256 "122aa991c9b5f4cf89be90820e949559b09c2cd638720b78d448e255379b0076"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.102/git-sc-x86_64-apple-darwin.tar.gz"
      sha256 "855b96529c94d4f136bb18f8617f5a40db0a5f2ab7612b4a4a22ad81e3721465"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.102/git-sc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe3618a249142b88e0dd6d9fa8c2d90be8078b92547f171710c8ab861558363b"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.102/git-sc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfa03eee1ee739a5d0b26759fe4a23a5944cae9a8a909add7cdcfcab40b3fbe9"
    end
  end

  def install
    bin.install "git-sc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sc --version")
  end
end
