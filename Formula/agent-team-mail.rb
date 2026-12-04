class AgentTeamMail < Formula
  desc "CLI for local agent team mail workflows"
  homepage "https://github.com/randlee/atm-core"
  version "1.7.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/randlee/atm-core/releases/download/v1.7.0/atm_1.7.0_aarch64-apple-darwin.tar.gz"
      sha256 "e5b4e81b60ba02935660f9e102e9fd6cc5a0504adef457aae3afe7fed85ec31f"
    end

    on_intel do
      url "https://github.com/randlee/atm-core/releases/download/v1.7.0/atm_1.7.0_x86_64-apple-darwin.tar.gz"
      sha256 "92504ca6e2e384b2a72cda443b45d313b6a5673333700a33ec3b0d1a639004c5"
    end
  end

  on_linux do
    url "https://github.com/randlee/atm-core/releases/download/v1.7.0/atm_1.7.0_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8d6523774ef0c51641ddb04bf2dc89a2c7f8056ce3d0a78079da7bd34f0d5d38"
  end

  def install
    bin.install "bin/atm"
    bin.install "bin/atm-daemon"
    (pkgshare).install Dir["share/doc/atm/*"]
  end

  test do
    assert_match "ATM CLI", shell_output("#{bin}/" + "atm" + " " + "--help")
  end
end