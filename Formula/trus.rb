class Trus < Formula
  desc "Versioned type contracts with evidence and release review"
  homepage "https://github.com/randlee/trus"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/trus/releases/download/v0.1.4/trus_0.1.4_aarch64-apple-darwin.tar.gz"
      sha256 "773375256b81c0dfb770f1563f993ef4e609ead09a58e0fd0b8c99214337d72a"
    end

    on_intel do
      url "https://github.com/randlee/trus/releases/download/v0.1.4/trus_0.1.4_x86_64-apple-darwin.tar.gz"
      sha256 "00308cd857596d34d5dcfbb45b6fd881f5775592a5293326e75e9a317a4b113d"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/randlee/trus/releases/download/v0.1.4/trus_0.1.4_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "93cc2cb28376e2b8275f92c576cc270b6b8ab253a930c7c1ef61ef0bff9137dc"
  end

  def install
    bin.install "bin/trus"
    bin.install "bin/trus-daemon"
  end

  test do
    assert_match "trus ", shell_output("#{bin}/" + "trus" + " " + "--version")
  end
end
