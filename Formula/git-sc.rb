class GitSc < Formula
  desc "AI-powered smart commit message generator for coding agents"
  homepage "https://github.com/owayo/git-smart-commit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.100/git-sc-aarch64-apple-darwin.tar.gz"
      sha256 "9b5b110fe2511caf4c58ad17f4514d97777b2bcaf0ab0ba9c7fbff434c3780fd"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.100/git-sc-x86_64-apple-darwin.tar.gz"
      sha256 "c79b6b6e22f53c0aa43ea4f8e21daf500f60eb5ca45b6e4a180bcc3d9a4f6d0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.100/git-sc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "671454d4d5258f4c51c749709299a963b955b1eed0c302256aafca82bae65d6a"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.100/git-sc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f90b4de2d769b688d3251a40ae969e6713d756499737a0da69c66e2f3c86e614"
    end
  end

  def install
    bin.install "git-sc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sc --version")
  end
end
