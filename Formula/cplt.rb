class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-231100-22c9349"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-231100-22c9349/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "b3d60672a381c99e86ed92be383ae4857b982892dc67cbb7d8322aa270998f1b"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-231100-22c9349/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "84dabc68ab276b197cf4e6d2f858ee6ef15dd1ec87f17ac911088f22b0b9eddc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-231100-22c9349/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1dcce563687fe0476d477c33227583a7e92342df072fc4bd957b0606eda4f42"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-231100-22c9349/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07db4d053843d678f93503d74b1c9598eee85f4571b8572ac4c462ab388752c5"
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
