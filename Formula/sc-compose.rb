class ScCompose < Formula
  desc "Standalone CLI for template composition"
  homepage "https://github.com/randlee/sc-compose"
  version "1.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/randlee/sc-compose/releases/download/v1.10.1/sc-compose_1.10.1_aarch64-apple-darwin.tar.gz"
      sha256 "ea58b868ec699313121a10ac2bbd2be53c02e07bf47b038e1cf8f687476de0dd"
    end

    on_intel do
      url "https://github.com/randlee/sc-compose/releases/download/v1.10.1/sc-compose_1.10.1_x86_64-apple-darwin.tar.gz"
      sha256 "64671548bfaae8558f3de71997ba237f4bf95764be15c4cd41b10469a42e85e5"
    end
  end

  on_linux do
    url "https://github.com/randlee/sc-compose/releases/download/v1.10.1/sc-compose_1.10.1_x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7767fea02cab3c7b4f3ef79bc074ae494d1aefd42e7a80630fbd7034a967f316"
  end

  def install
    bin.install "bin/sc-compose"
    (pkgshare/"examples").install Dir["share/sc-compose/examples/*"]
  end

  test do
    assert_match "hello", shell_output("#{bin}/" + "sc-compose" + " " + "examples list")
  end
end