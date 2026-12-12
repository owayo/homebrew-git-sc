class GitSc < Formula
  desc "AI-powered smart commit message generator for coding agents"
  homepage "https://github.com/owayo/git-smart-commit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.104/git-sc-aarch64-apple-darwin.tar.gz"
      sha256 "3af2ee54cf39651c10258cafb0c9da64e3eab889c6f0b1f8a59ddce7d5c59af9"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.104/git-sc-x86_64-apple-darwin.tar.gz"
      sha256 "bcc60f203b157764dbf7061807c6cce04a3c4e8a038bdf2bd13eb641d76dc67f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.104/git-sc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e585b42a8b1f4284df8ba6279b865905f843cbbbbaac82e27c1dc13f54d12cb"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.104/git-sc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "74f5438632741499f982fdc7b04d1aed498cb2587c6c1244a3590a038cf35675"
    end
  end

  def install
    bin.install "git-sc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sc --version")
  end
end
