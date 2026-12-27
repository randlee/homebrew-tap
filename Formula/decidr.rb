class Decidr < Formula
  desc "TypeSafe decision client (decidr), sitr tree-sitter CLI, workspace crates, and Python bindings for Synaptic Canvas agents"
  homepage "https://github.com/randlee/sc-agent"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.3/sc-agent_0.6.3_aarch64-apple-darwin.tar.gz"
      sha256 "d11c2224625572b501e7a8f8a5b3b56fb2a0b3e4b0bd83c9dba162f77743b1cd"
    end

    on_intel do
      url "https://github.com/randlee/sc-agent/releases/download/v0.6.3/sc-agent_0.6.3_x86_64-apple-darwin.tar.gz"
      sha256 "28d297732a5b2933f68d1e3a7a4390992b10ffcdf661e339118a89f5fed290cd"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-agent/releases/download/v0.6.3/sc-agent_0.6.3_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "396706383ddbd4be40b40ec47c918bdb9c0038725ef839b1f58ecc2c308f0011"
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