class GitSc < Formula
  desc "AI-powered smart commit message generator for coding agents"
  homepage "https://github.com/owayo/git-smart-commit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.105/git-sc-aarch64-apple-darwin.tar.gz"
      sha256 "51de8e796808a7c437d30d1ea2b09977f8200d031b62b4396e1af89862bb61c6"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.105/git-sc-x86_64-apple-darwin.tar.gz"
      sha256 "dc0028675e1ac78b10905b0b3ed38dcd761d71e6c1e4524b4f1a3ab6f6c41d71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.105/git-sc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e99fc535b7d922cd2172a3a236f82e5e53636576d09c4790ce81b86cc558f44"
    else
      url "https://github.com/owayo/git-smart-commit/releases/download/v26.12.105/git-sc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfafc4982aca49012719f3b457a157f711cc8ce03c0b89ad13656bf186250ec4"
    end
  end

  def install
    bin.install "git-sc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-sc --version")
  end
end
