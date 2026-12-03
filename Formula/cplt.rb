class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-124225-05bc443"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-124225-05bc443/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "f8b2079367dca850742d0606d2ce0a0452f2655facafcc13151cacdd67b2df09"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-124225-05bc443/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "e860d7cbe5b1483d7853e1a8ddd5b4a6f94f5ef059d124201bd8b6403cd43d71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-124225-05bc443/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3029fec424f5aee1c7c47f51e37ef93ed361512d636758152c99b2249894bf1d"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-124225-05bc443/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bc377cc93a9ca18fa2e724a042a3f0ba336e6e8fb205bbaa952918b4dd38ae7"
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
