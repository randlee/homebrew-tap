class Docli < Formula
  desc "Language-agnostic CLI documentation generator: HTML + Markdown from a neutral command-tree JSON"
  homepage "https://github.com/randlee/docli"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/docli/releases/download/v0.4.0/docli_0.4.0_aarch64-apple-darwin.tar.gz"
      sha256 "cc16b072f8fb30434ba05cf5ec3463abb950208d40c1f385049178c8157b9aea"
    end

    on_intel do
      url "https://github.com/randlee/docli/releases/download/v0.4.0/docli_0.4.0_x86_64-apple-darwin.tar.gz"
      sha256 "54791875a41d651c34293e3fd6a2b17d28bb87c1bf05e1ecea466abed10c4596"
    end
  end

  on_linux do
    url "https://github.com/randlee/docli/releases/download/v0.4.0/docli_0.4.0_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fc3ce476a336844f8ac0d15df4e613980deff4006b0bf5d64812118f0446d696"
  end

  def install
    bin.install "bin/docli"
    bin.install "bin/cargo-docli"
  end

  test do
    assert_match "Language-agnostic CLI documentation generator", shell_output("#{bin}/" + "docli" + " " + "--help")
  end
end