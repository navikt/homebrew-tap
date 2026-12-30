class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-130724-c44d04a"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-130724-c44d04a/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "f654cfc593444ac1adb8feede585e6e7a9b3caf64633393bff2845d70161aa71"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-130724-c44d04a/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "4d9f4a671b649bf0be023308121dff477797e1b9928f690a2378fd957dd14a9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-130724-c44d04a/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b253abd6a14413be0976e7075c1f051ef0c2e819866e4030edf43c2c6f47161"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-130724-c44d04a/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9269dd117aee208c521cd2a8faf3de2df7f6e3270e676d773bf06d6fd65244fb"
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
