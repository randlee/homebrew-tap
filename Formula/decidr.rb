class Decidr < Formula
  desc "TypeSafe decision client (decidr), sitr tree-sitter CLI, workspace crates, and Python bindings for Synaptic Canvas agents"
  homepage "https://github.com/randlee/sc-agent"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-agent/releases/download/v0.5.1/sc-agent_0.5.1_aarch64-apple-darwin.tar.gz"
      sha256 "b16ed89c6495099844e2534aa59dc02ea4fb8a9868fc45f837e126eb2ac07267"
    end

    on_intel do
      url "https://github.com/randlee/sc-agent/releases/download/v0.5.1/sc-agent_0.5.1_x86_64-apple-darwin.tar.gz"
      sha256 "22cfc42025b82738a1c08ab02e2f1291653152f178cdb4a27426aa919d357319"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-agent/releases/download/v0.5.1/sc-agent_0.5.1_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4fb6c5d72fcd8883d1298ed129eb0bc8055be25edb5264d1815c010195af11cf"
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