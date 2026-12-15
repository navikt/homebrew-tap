class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.15-132433-d0c7060"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-132433-d0c7060/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "aeaf2cb170892be326c484a894cf20c471472cefe0f6b54e8b74df4b1aea9769"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-132433-d0c7060/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "7ed92209876dbe09301d20e6c979d4ff0e411336fffd2e7ecd37baa56c73110d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-132433-d0c7060/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50c907ca98a2c7b5fc5db25a76f13dae102fb81da4cfedceec814d826c5c4e0f"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-132433-d0c7060/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "496802123818e17fba7700347da37af6d659e952b2dee7c278614c3d6b050f05"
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
