class Trus < Formula
  desc "Versioned type contracts with evidence and release review"
  homepage "https://github.com/randlee/trus"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/trus/releases/download/v0.1.1/trus_0.1.1_aarch64-apple-darwin.tar.gz"
      sha256 "ce4437dcf42056bdcb799f0d6fb7dca71224a9ff8ce457ebd9edd3fb491fc1a7"
    end

    on_intel do
      url "https://github.com/randlee/trus/releases/download/v0.1.1/trus_0.1.1_x86_64-apple-darwin.tar.gz"
      sha256 "e5251425440b2a8ed54c807149ff6fd940c1226534d677141a57f3696c733eb4"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/randlee/trus/releases/download/v0.1.1/trus_0.1.1_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d56c1679cd9310fd5bb9c38a7499fb798eb353dda95f6cbbc64473a687df2282"
  end

  def install
    bin.install "bin/trus"
    bin.install "bin/trus-daemon"
  end

  test do
    assert_match "trus ", shell_output("#{bin}/" + "trus" + " " + "--version")
  end
end