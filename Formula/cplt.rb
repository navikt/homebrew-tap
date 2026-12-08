class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.08-101054-3e528e3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-101054-3e528e3/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "29437c4df6ce9954ce8df1c2e1517002347c4aca730a846344232db649640ed3"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-101054-3e528e3/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "4a7f6df8199165eeb2974177308cb166b0df003b6e90e32bb79b769e462bb5d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-101054-3e528e3/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ad9d8e3899efb1ceba15505db905a705c003f0ed7e158b9ee9ed741f4fc79fa"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-101054-3e528e3/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "526b0996e27acd56b6f0dbd31700ee75c2f0c8b700796148e4a92d36e111e1b0"
    end
  end

  def install
    bin.install "cplt"
  end

  def caveats
    <<~EOS
      No cplt config yet? Run this to get the recommended defaults:
        cplt config init
    EOS
  end

  test do
    assert_match "cplt", shell_output("#{bin}/cplt --version")
  end
end
