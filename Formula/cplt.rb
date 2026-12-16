class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.16-134232-97370d7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-134232-97370d7/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "64501f0fd7a7fa574a9a94dcd45263df80c6dc1689d58eba7896223cb0518d3a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-134232-97370d7/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "cfa70f79bcff2f3188ba27bf7fc66053fcb06c6b20ac6943d33a7c1b158bf891"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-134232-97370d7/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a22e8c5ff53ed1d52b409955f56cb3f0dc821dcae889cd12a75a42b665084e56"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-134232-97370d7/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d39882779ef2e57c3f9f9044350c1f2a30a1fb35e99432097cb7c6a5316b5b9"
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
