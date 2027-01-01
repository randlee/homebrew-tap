class Decidr < Formula
  desc "TypeSafe decision client (decidr), sitr tree-sitter CLI, workspace crates, and Python bindings for Synaptic Canvas agents"
  homepage "https://github.com/randlee/sc-agent"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.5/sc-agent_0.6.5_aarch64-apple-darwin.tar.gz"
      sha256 "39ae910e8c9a1920c97bd509bcb7b610a32f2c1cd7dcfb562b3a94214dbe4060"
    end

    on_intel do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.5/sc-agent_0.6.5_x86_64-apple-darwin.tar.gz"
      sha256 "dbbd87eb8e80c014c72be78e78c64d06722c537fa3830452c11a55d61e8245ba"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-agent/releases/download/v0.6.5/sc-agent_0.6.5_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ab9f36d40aa946f841ae1231f8e4a3895386777cf9c27ecb85d429ba3bcf98c4"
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