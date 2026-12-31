class Trus < Formula
  desc "Versioned type contracts with evidence and release review"
  homepage "https://github.com/randlee/trus"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/trus/releases/download/v0.1.2/trus_0.1.2_aarch64-apple-darwin.tar.gz"
      sha256 "f9c1cb043656296df9e79e73c3953b494de351dc6a09d75d91ac5b8b83f48239"
    end

    on_intel do
      url "https://github.com/randlee/trus/releases/download/v0.1.2/trus_0.1.2_x86_64-apple-darwin.tar.gz"
      sha256 "23709e6e9aa7fcdf7d3f6100785153e22578fc6688997e285a0f6c63e7dc1999"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/randlee/trus/releases/download/v0.1.2/trus_0.1.2_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "222219b229327e95af316aaa658bfa1516ddf4af2d629eff6ec5eb67a5fce07c"
  end

  def install
    bin.install "bin/trus"
    bin.install "bin/trus-daemon"
  end

  test do
    assert_match "trus ", shell_output("#{bin}/" + "trus" + " " + "--version")
  end
end
