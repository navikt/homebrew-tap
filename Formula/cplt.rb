class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-160729-1c38ece"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-160729-1c38ece/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "e36d39005e2c14744194c0c1cfc79c998a8ebc3a9efc8e1b8c3051a6cc68c03c"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-160729-1c38ece/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "1240259d069f5bacfd5770b6d01e4d47e4a382dd14ecb675768e485c6b178f6b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-160729-1c38ece/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cfed1a73170433440aaf87e612c9530f67fe9d48648dbbc84e191a51bbe38dac"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-160729-1c38ece/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "607bee47b0a0c07d7d1e9b5a0ab4ce74c5e63f5b12d520e2b17f6190fcecafb4"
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
