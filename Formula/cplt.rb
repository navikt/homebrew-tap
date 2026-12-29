class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-152228-37d5c37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-152228-37d5c37/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "99ad5466960b0c0cf5e58a50bbfd4e70ae948568e5aa3b494241c135c08ed081"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-152228-37d5c37/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "a7f9a3c866f9f8d825eadf9b704e31b9f2540ac3c11d7d3cc6e185c1daa3a1bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-152228-37d5c37/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fd25b08879c7ef3b42d85eb22ee08e79bb7938ef9aa2cde9ed0cc94bc8ac88c6"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-152228-37d5c37/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3248df157b5bf23378b4e67f529dd83aa760eac90b5f704053bf87f2a5981cf"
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
