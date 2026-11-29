class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.11.29-082021-da89d2d"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-082021-da89d2d/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "70b2bcd17f48c517d1355f8fd57953038db5c4012a54d9d4fac938b493d280f2"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-082021-da89d2d/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "6edb25834f4589f6eb3f8cfe23d30b5bb1fdcbebb6058f9c1532e3e2372480a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-082021-da89d2d/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5efc60e838fabf49a6d1edd566a539f2537d5d188fb09b40c6ea6f29874f83cc"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-082021-da89d2d/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd30d6f5dd1a64f993752f376e941a2e0b8a4ab602669d61836b3a819968e09c"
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
