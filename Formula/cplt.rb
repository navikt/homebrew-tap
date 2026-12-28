class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-132948-fc47a7b"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-132948-fc47a7b/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "9924e5b3e35de7a70148776e02b2c16e6e54f52b1849db6d39bf5442ad85f1d1"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-132948-fc47a7b/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "fffbac0bbfb86baff75948d1d19dce6aa9c73d68505d4eadd1c37a8357749ab4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-132948-fc47a7b/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83f0936eb31fe0dfd58d9352f2986233cfd3f57764bab4dd323cdf1ef87094b2"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-132948-fc47a7b/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c99865c4ebde654c9fe4f65f173165f94542f28f7ae39cadf865c8f17ee97c27"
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
