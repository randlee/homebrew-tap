class Trus < Formula
  desc "Versioned type contracts with evidence and release review"
  homepage "https://github.com/randlee/trus"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/trus/releases/download/v0.1.3/trus_0.1.3_aarch64-apple-darwin.tar.gz"
      sha256 "1500a9c9f1dafaa91e09fad3b3829063822dcfffa0cfa81f325a2c8e2fe6c8ea"
    end

    on_intel do
      url "https://github.com/randlee/trus/releases/download/v0.1.3/trus_0.1.3_x86_64-apple-darwin.tar.gz"
      sha256 "9dc39bbcd7e5fe4ea899792934e981a4a909687a793698ade5413bd5710cd976"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/randlee/trus/releases/download/v0.1.3/trus_0.1.3_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e4859bc8aa71f30ae06a07072ac628a0dba45178eef391cc119e5f5251ca7471"
  end

  def install
    bin.install "bin/trus"
    bin.install "bin/trus-daemon"
  end

  test do
    assert_match "trus ", shell_output("#{bin}/" + "trus" + " " + "--version")
  end
end
