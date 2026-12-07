class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.07-201954-3a11332"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-201954-3a11332/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "1757b9b6a32239f9c6f3f8b4d5ef03aa01814cbfdd16c2c1a650ada3e54b46de"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-201954-3a11332/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "b4e4bb6bf79b71d96cef8d4d48d63daffb8016efa489bb90365446e9ad53fd0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-201954-3a11332/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad23426b5da35e443ff03a15a4d683d45473eb6463387c1f900aedc3a0d58264"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-201954-3a11332/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "516f263ad5df81c071a0fd9a3baa034ecc31d8d1cde8178f00f1170f6fd717ae"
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
