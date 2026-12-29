class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-133642-ebc18ae"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-133642-ebc18ae/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "a327de8fd34ee4bbe711b1ff8262a35097c2772a216729a5ab88b963b5385e36"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-133642-ebc18ae/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "10bbc6265932b81cc53923a01ace6e42d6ec579655fd40aac291347b5c67e13f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-133642-ebc18ae/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c2bf7a9f5f0acabd35e2b05b26fcd7629524066824905e85e5b7ccfc1cb2018"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-133642-ebc18ae/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "742ca1d5c8255fbf49ff486f1300e8a7fe53fc6d2c85de024fe4ddc8f1877bbe"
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
