class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-094745-602af39"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-094745-602af39/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "3c7aaae414ec7c43a1e067e80631241c144036db3e6eaf51f541af75cda90d00"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-094745-602af39/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "af059b26e8e33ca7b64f800da35cc94a0e91d664a73279ddcc5b5823fa18e86f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-094745-602af39/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59491b92c01fc9b42c9a9bb3712c37fd10e10b7caa7acdab5aaf90a3feabd05f"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-094745-602af39/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8eb95c497832b5f464e835763d740f3db0c0d3a99392afb19cfb8b50d5ec8aec"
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
