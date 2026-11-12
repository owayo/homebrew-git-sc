class GitSc < Formula
  desc "AI-powered smart commit message generator for coding agents"
  homepage "https://github.com/owayo/git-smart-commit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.11.100/git-sc-aarch64-apple-darwin.tar.gz"
      sha256 "0b3fe16dd51ce264380ee17a48fae80389ee335b293c71f0823f1d346a928161"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.11.100/git-sc-x86_64-apple-darwin.tar.gz"
      sha256 "22b4016a1c831d3602809754942898ce5912921a8a043cd9554c20f237819a55"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.11.100/git-sc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22025c32f22bbda35783c97880cedd794e41a34c977c8480a3a36bf14e85c8b6"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.11.100/git-sc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "027aa540a13b0767b66c9232e62a99b60f5d77af948542c0c73ac15a25ef1caf"
    end
  end

  def install
    bin.install "git-sc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sc --version")
  end
end
