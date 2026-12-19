class Docli < Formula
  desc "Language-agnostic CLI documentation generator: HTML + Markdown from a neutral command-tree JSON"
  homepage "https://github.com/randlee/docli"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/docli/releases/download/v0.3.1/docli_0.3.1_aarch64-apple-darwin.tar.gz"
      sha256 "b140e7a42090a218f7a60d4d112259e969f409d79698e0af596d6eb3030e2c81"
    end

    on_intel do
      url "https://github.com/randlee/docli/releases/download/v0.3.1/docli_0.3.1_x86_64-apple-darwin.tar.gz"
      sha256 "eddf34e225e2e7dda7a2e0defa02ef30dc602781859d0fc8e22f55efb282c517"
    end
  end

  on_linux do
    url "https://github.com/randlee/docli/releases/download/v0.3.1/docli_0.3.1_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "460739f002833336432d46200a81a4ebab2e677998fa7a5d1e366fb8e45eb992"
  end

  def install
    bin.install "bin/docli"
    bin.install "bin/cargo-docli"
  end

  test do
    assert_match "Language-agnostic CLI documentation generator", shell_output("#{bin}/" + "docli" + " " + "--help")
  end
end