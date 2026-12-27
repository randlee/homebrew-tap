class ScCompose < Formula
  desc "Standalone CLI for template composition"
  homepage "https://github.com/randlee/sc-compose"
  version "1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-compose/releases/download/v1.11.0/sc-compose_1.11.0_aarch64-apple-darwin.tar.gz"
      sha256 "087653e3c07206c0afe3ce366aa48e7913492b0b7c0ff2087bc2a148afa36db7"
    end

    on_intel do
      url "https://github.com/randlee/sc-compose/releases/download/v1.11.0/sc-compose_1.11.0_x86_64-apple-darwin.tar.gz"
      sha256 "77a49a859e01736b40c349ad4baa4382bd7df7835b12af60b87d575f8e65d0d8"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-compose/releases/download/v1.11.0/sc-compose_1.11.0_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "51e66bfcafa9a4e8a7cc7aac6796ceb949b86286af23337b61f12551171ecef5"
  end

  def install
    bin.install "bin/sc-compose"
    (pkgshare/"examples").install Dir["share/sc-compose/examples/*"]
  end

  test do
    assert_match "hello", shell_output("#{bin}/" + "sc-compose" + " " + "examples list")
  end
end