class GitSc < Formula
  desc "AI-powered smart commit message generator for coding agents"
  homepage "https://github.com/owayo/git-smart-commit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.103/git-sc-aarch64-apple-darwin.tar.gz"
      sha256 "ebd41285ab0ec1d6cd0acd886ac830c2e472c7cde3b7c5f482ebfe86fbbc9c35"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.103/git-sc-x86_64-apple-darwin.tar.gz"
      sha256 "9223e836e0e995eff0a3ac8fd275f05663e62c7b4d66b958724cc096ae308c38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.103/git-sc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b366689855171e15056d13676170675c2bc7420cc11f001f09faa0df6e4bb07b"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.103/git-sc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae467b642ed2b5d342a882205ddb9d91941dc450a78088a38627ca7a6edb6fa5"
    end
  end

  def install
    bin.install "git-sc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sc --version")
  end
end
