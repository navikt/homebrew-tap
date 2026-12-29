class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-183707-97cbcd4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-183707-97cbcd4/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "5904defed91c7dd3ff6e596eed63beddcbc0c66e9cbcf940cb7df0ac04870d70"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-183707-97cbcd4/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "67b4e358bbf82d670d6e8d9fcfb992988323040d94288cbee0ea9c4428ec068a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-183707-97cbcd4/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e1828543f4026e91e1dd8256a0f9faf4a1b40a1030e13a4c8d2e958cbb49616"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-183707-97cbcd4/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79a9eaab1543c16bcae831a35a1859a5c3af88ce2d2902c3310b15ae7ccec6eb"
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
