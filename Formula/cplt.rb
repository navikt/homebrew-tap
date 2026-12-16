class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.16-150007-121221e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-150007-121221e/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "f831e4a4e9f01dc8fbb978da95e08193df1d2cff5c35a2b501844ddb0cc37b4a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-150007-121221e/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "8287bfe2427d1290271f03d20202fd273803a37c6688a36254839ddfdac9298e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-150007-121221e/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79c6f3db9f2c2f86bfc4f59b69b8207107dee2ac6ec7151fbbe308ef40cca05d"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-150007-121221e/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2b9de6039ebe36f2659db9c0ef29b274890eaef944cc455bcb3dd3720bf3675"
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
