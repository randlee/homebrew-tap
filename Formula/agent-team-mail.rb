class AgentTeamMail < Formula
  desc "CLI for local agent team mail workflows"
  homepage "https://github.com/randlee/atm-core"
  version "1.7.2"
  license "MIT OR Apache-2.0"

  depends_on "randlee/tap/sc-compose"

  on_macos do
    on_arm do
      url "https://github.com/randlee/atm-core/releases/download/v1.7.2/atm_1.7.2_aarch64-apple-darwin.tar.gz"
      sha256 "b75eea322b29689fb5bbf753b2794cd8322ef8412ba0f850d9a07d474f126c52"
    end

    on_intel do
      url "https://github.com/randlee/atm-core/releases/download/v1.7.2/atm_1.7.2_x86_64-apple-darwin.tar.gz"
      sha256 "d60e4a4b9781fa3158b974b601d3eaa70e7b69b72c4474456a45bd47a9c0712c"
    end
  end

  on_linux do
    url "https://github.com/randlee/atm-core/releases/download/v1.7.2/atm_1.7.2_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0d94302c7733fd491843cd34e68ac72db52a75a1907f0f2344d2dcaeedae7678"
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