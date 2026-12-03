class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-133543-e3666d3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-133543-e3666d3/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "f4caf95f3c6334888c90dd3bfcb29edfcfd20d1ce3ef07f7ace69b9ee1f4de39"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-133543-e3666d3/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "be3728cecf490fb4c63b0f695c16628b9e13f00ba46e72e0d67866a53c5a806f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-133543-e3666d3/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "013faaa7b0e397a1e17d2d0ea8b7427ba5809eeda30e1c1a76317c7d0221b5d7"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-133543-e3666d3/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e232e33fc5adff583580745f785eb986e1f61d0eb53eb1e66a64e2e2fea9ede5"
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
