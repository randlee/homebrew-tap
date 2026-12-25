class Decidr < Formula
  desc "TypeSafe decision client (decidr), sitr tree-sitter CLI, workspace crates, and Python bindings for Synaptic Canvas agents"
  homepage "https://github.com/randlee/sc-agent"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-agent/releases/download/v0.5.2/sc-agent_0.5.2_aarch64-apple-darwin.tar.gz"
      sha256 "ef1760b76cf9a9fe9f65577327b487766d22c44932db607f7c6942ad697c5d0b"
    end

    on_intel do
      url "https://github.com/randlee/sc-agent/releases/download/v0.5.2/sc-agent_0.5.2_x86_64-apple-darwin.tar.gz"
      sha256 "8ada7dcc72736e5b2c52ec46364b964dc2395020ced79e4f756ad255b7a5fbd1"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-agent/releases/download/v0.5.2/sc-agent_0.5.2_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6871b5d70f75ed00e953da7a042c4deba40cfb40aba385f5b077153d431a1d7e"
  end

  def install
    bin.install "bin/decidr"
    bin.install "bin/sitr"
    (pkgshare/"docs"/"decidr").install Dir["docs/decidr/*"]
    (share/"doc"/"sc-agent").install Dir["share/doc/sc-agent/*"]
    (pkgshare/"docs"/"sitr").install Dir["docs/sitr/*"]
  end

  test do
    assert_match "decidr", shell_output("#{bin}/" + "decidr" + " " + "--version")
  end
end