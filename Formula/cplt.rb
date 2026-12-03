class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-192123-5dcf4b9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-192123-5dcf4b9/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "6013e5e627609cb45a2f230fd5c6db62bf9e95fca30a7dc8a13d80fb210c804a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-192123-5dcf4b9/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "93b17cb3a20233988dc8a979174567722bfce4072dd4b7d094f6f11008ae62ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-192123-5dcf4b9/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0222a901031c15ee6ecab1cc239bd9a9d1c2f89be63e6a0b7e040b158c9fbb73"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-192123-5dcf4b9/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "405b84e102b3d11623c760a426f70d384cd0193f497cd7214b26b3e66dbfdc73"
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
