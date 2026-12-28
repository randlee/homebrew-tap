class Decidr < Formula
  desc "TypeSafe decision client (decidr), sitr tree-sitter CLI, workspace crates, and Python bindings for Synaptic Canvas agents"
  homepage "https://github.com/randlee/sc-agent"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.4/sc-agent_0.6.4_aarch64-apple-darwin.tar.gz"
      sha256 "178932167a62c2f2fbc7e9e02429a7c647ea35dd2afcb09128235f7a0cf13762"
    end

    on_intel do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.4/sc-agent_0.6.4_x86_64-apple-darwin.tar.gz"
      sha256 "23c58522e7613f1a18737e8a94758d8a6bab55cd745117d802ec769170d294f7"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-agent/releases/download/v0.6.4/sc-agent_0.6.4_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "26b4a986b892586407efa9353018befa98737d1e67def09e7a7a3c1459f6d9f4"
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