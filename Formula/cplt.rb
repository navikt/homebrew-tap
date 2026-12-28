class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-140440-cda4481"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-140440-cda4481/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "ebb7ae44d87ab867c732e47f495dd8fb40e574433fb9e8c768548698ccc57ca8"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-140440-cda4481/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "438d0380a080347083d2dc2254671375821e591492a9a0add11d3a43daa69b24"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-140440-cda4481/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e30bbc980904ddf6ce8f491884342ba6a18352a1483dd7dda2c3e7e4472a85e3"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-140440-cda4481/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "414571585441ab1d9e4f919254f56a51116a4c7a46158da31190249b7555d6e4"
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
