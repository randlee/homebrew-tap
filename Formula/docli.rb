class Docli < Formula
  desc "Language-agnostic CLI documentation generator: HTML + Markdown from a neutral command-tree JSON"
  homepage "https://github.com/randlee/docli"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/docli/releases/download/v0.5.0/docli_0.5.0_aarch64-apple-darwin.tar.gz"
      sha256 "7ac34c7ac54ecf0580b34aaf97e4786b1a9c1eec4b997d25fb0bb06425ced83b"
    end

    on_intel do
      url "https://github.com/randlee/docli/releases/download/v0.5.0/docli_0.5.0_x86_64-apple-darwin.tar.gz"
      sha256 "7f8c31f0ba899bc692618b0164dc4ff9e62a70216e219ac61bad786c2eb7235d"
    end
  end

  on_linux do
    url "https://github.com/randlee/docli/releases/download/v0.5.0/docli_0.5.0_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1f08fafd53d1cd53a3f937e06f847881e9a3965f8fb9ee8c5a0b3a705c0596ed"
  end

  def install
    bin.install "bin/docli"
    bin.install "bin/cargo-docli"
  end

  test do
    assert_match "Language-agnostic CLI documentation generator", shell_output("#{bin}/" + "docli" + " " + "--help")
  end
end