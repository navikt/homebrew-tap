class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-180546-b11fa93"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-180546-b11fa93/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "5904f46fbab81cc5e23a5b6d3b2eab6f11841cf6bd8269f3257d683a16038b35"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-180546-b11fa93/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "2564c33811247bb6fb82e78a0c9ad6dfa5c13f496ef794e2380b10f50194fdb2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-180546-b11fa93/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91b51530ce6d2108b41385a5f7fb33369e59c4ba90bc1c0694e13fa6ce76fa99"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-180546-b11fa93/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b100fc043a9be3233cd7b81858983988cb19d4e0b53f4a9c9d522b12e55a50a7"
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
