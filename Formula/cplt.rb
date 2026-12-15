class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.15-164842-4f19277"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-164842-4f19277/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "db2c7c710387f4be01f7bbb224e06f5de36c2ff8c79884dfe5d8d31c2e91413e"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-164842-4f19277/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "8f2156dd571b461d484c61ab53235426312807a1506e4c6cb319020914066cc5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-164842-4f19277/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "900a4db53851d93f228cf952c905aec826f60e78e357632db13cb13b5061bb22"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.15-164842-4f19277/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d8edfc9cbc9b7655728d2f1c1b95c3df098e3d184cd3c9a99d4d019385f03336"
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
