class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.04-191208-877f367"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-191208-877f367/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "060a465017cfd209de5c1e5523ed2270ae719bf6dffb0e5895d9123746cc5b7b"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-191208-877f367/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "bb9507172717779939cbfa7ee27894e3071c751cbdda4e14b0bb5e4b62b0b835"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-191208-877f367/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ba646c6f2ec0f89ee2c6c74de8f090a5e4387ef8d0bd1672ec6179afc73f146"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-191208-877f367/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ac504036a52065cec1a8ba9316b34fdd9f1cd4d2c8986d77e7818f85df3ae62"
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
