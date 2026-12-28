class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-150317-9f1e995"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-150317-9f1e995/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "90b34ac6f7fdf68d89efb383a30d2adc507a93efbe5d3648b8369b64c359f759"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-150317-9f1e995/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "4349da68e76019d9b0c2cad548e06461276dbb284c14d19a76db56bb023918be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-150317-9f1e995/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6bab017937d4d7d8414b6c9b46b2d7c130f7870df045fd387770a928d142336"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-150317-9f1e995/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "713246de212093dfb37b9d1ff8ddec11175f9fd5303ab4400372496da96fa4fe"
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
