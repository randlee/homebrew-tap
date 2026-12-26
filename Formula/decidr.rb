class Decidr < Formula
  desc "TypeSafe decision client (decidr), sitr tree-sitter CLI, workspace crates, and Python bindings for Synaptic Canvas agents"
  homepage "https://github.com/randlee/sc-agent"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.0/sc-agent_0.6.0_aarch64-apple-darwin.tar.gz"
      sha256 "695c1ba4b4e157631a98e1e6ff86dc476fc18b5313b6db8f5834c2721a615386"
    end

    on_intel do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.0/sc-agent_0.6.0_x86_64-apple-darwin.tar.gz"
      sha256 "d072683f9e84996c5f17785ddf33778780af3c1054c78043cee73e8ea95142ea"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-agent/releases/download/v0.6.0/sc-agent_0.6.0_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "891c1cfe6f9cda55b58e18ba5b72403ac3a89e611a04c632a18faf3fcabba0bf"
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