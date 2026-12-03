class GitSc < Formula
  desc "AI-powered smart commit message generator for coding agents"
  homepage "https://github.com/owayo/git-smart-commit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.101/git-sc-aarch64-apple-darwin.tar.gz"
      sha256 "8c68dcb5b28d946801848e281ee5c1c283e1f4297c72d97b73ddbd738b77a9c8"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.101/git-sc-x86_64-apple-darwin.tar.gz"
      sha256 "8288df59e9c1df620dbd46625522b56b3eba208e814f09e4796b5fe2017a7548"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.101/git-sc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9089b0d1b1e07e87d4b892aa302caf753edcf6fbb243acc3cad7eae14921a38c"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.101/git-sc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58302516f8f9e17ddb1296ead2f7ce84253f4cb52c1c88356f5c56c154ebce13"
    end
  end

  def install
    bin.install "git-sc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sc --version")
  end
end
