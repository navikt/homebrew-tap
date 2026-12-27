class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.27-221430-7e07084"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-221430-7e07084/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "4c5908e5285008f5b5cedf80bafb4cf1aa89a419f0e7f7a617ba0c03a9784472"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-221430-7e07084/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "090fd1c408191cc2f6a02758d1ea2a4fb3b49c1b25b943bb9c45407e6f35d10c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-221430-7e07084/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e156afa04dc567582173e21b990a09fba88347a05c9b0e700cbd15f6e9332aed"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-221430-7e07084/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80a8614a0027ea85122d3ae69c5f64dfefe3969e8e856655d88e3d3240cabec2"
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
