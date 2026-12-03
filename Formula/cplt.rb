class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-110706-13bab3a"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-110706-13bab3a/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "2bca1f275863c581b1e081983a1e49297c2abfaa2b2a1b34d7f27a00d678d525"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-110706-13bab3a/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "9e5250dd7e0f943fc1b43a6116f930331ce12e64ef41a7b2f317a6321a3b6618"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-110706-13bab3a/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e22964e6745d6367dbb9d39d23a27d59706530c9d29b2b3e815126d463e34e8a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-110706-13bab3a/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c2d4915b7e2a0c69bc615551e90195a93b0bfae4340feb852127d2705310416"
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
