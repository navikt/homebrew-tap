class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-111912-06ba0c7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-111912-06ba0c7/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "cf489e4390f73320db0314fee00d078d550f108a742af82edb168d4e7531c222"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-111912-06ba0c7/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "d784d7f751ddee48e31905eea097a56544f1205c90c1f186e66731e3fc007741"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-111912-06ba0c7/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a8721d85a65b81af5e64309a4c0794d272ea7cf5c88e06a2409cab6478cfcc8"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-111912-06ba0c7/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2b6af5f1d6e8a6b0b486e3b5592c49e87e28a038118f54ea1cf7062f0260d63"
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
