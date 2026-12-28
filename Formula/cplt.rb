class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-104807-ea270e0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-104807-ea270e0/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "0d759f33a3b6496c0e332df7cc92fe28923db6f045b0fe827771f079a5e9df33"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-104807-ea270e0/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "4c056ebdd58cb2a11148f0be7606bba0c039ec5f8f87c84d496c7dfa161b6d15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-104807-ea270e0/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc1f887cc98552e6fab5332ebdfa451efe02f8f995a2cb964375a3a2682c2ddb"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-104807-ea270e0/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b7ad50374070625d12212343eaa31c668069040bb142baed7d31dfb2b9412c8d"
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
