class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-143049-328b475"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-143049-328b475/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "b1c9afb9bf981b2d165c15e0897a9401355c95e3b986942bd7b0052920284bc0"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-143049-328b475/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "2d05a023a5d9c40f603391eee00e3d43bba481f5afc973792289741bab56036b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-143049-328b475/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed530313834b540b1e8bc2860cac83876fd5a9bd99d82f9b0a0171f8144fc470"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-143049-328b475/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b0cdf760409af31c8111e30e6e7e570b50becb19ecf529f80a6e32bb1d1b044"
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
