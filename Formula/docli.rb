class Docli < Formula
  desc "Language-agnostic CLI documentation generator: HTML + Markdown from a neutral command-tree JSON"
  homepage "https://github.com/randlee/docli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/docli/releases/download/v0.3.0/docli_0.3.0_aarch64-apple-darwin.tar.gz"
      sha256 "eb3cfc1beb82afca92179fce0af92cfcf34aa8a01b912b8092839b2f650ec7a0"
    end

    on_intel do
      url "https://github.com/randlee/docli/releases/download/v0.3.0/docli_0.3.0_x86_64-apple-darwin.tar.gz"
      sha256 "00ad835cf2608189feb63f6e50ab7d47b53b93995b260be22fef00deff7f86af"
    end
  end

  on_linux do
    url "https://github.com/randlee/docli/releases/download/v0.3.0/docli_0.3.0_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "babefde1f71f15788704e02ada75b46ec561cfee313b7820fd47622b087c075a"
  end

  def install
    bin.install "bin/docli"
    bin.install "bin/cargo-docli"
  end

  test do
    assert_match "Language-agnostic CLI documentation generator", shell_output("#{bin}/" + "docli" + " " + "--help")
  end
end