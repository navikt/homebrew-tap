class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-073056-1aa262c"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-073056-1aa262c/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "c2b3c3280d127521579beac0c3d7409ee83ce73e3cdf418bd0a6e4821698d99d"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-073056-1aa262c/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "80e225ea0b52bf75d04674756877932a9998b272e8567ca55b5af13274c9a91e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-073056-1aa262c/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "139989870f32313894e8f3e443b92bfbd70a1b31d5b93fb6ee9c59decc31a621"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-073056-1aa262c/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd8ef21006b09a1824f59ae60761b2576da5f95103a213cd46ce284ec36ff709"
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
