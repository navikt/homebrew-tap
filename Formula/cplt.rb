class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-155149-7c9eee1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-155149-7c9eee1/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "c6cecd02d7b975cc3dd3b9e7539b89f16f5bb54cd3c6d959cc6430b5529cbd17"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-155149-7c9eee1/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "dfc2cf172de93ac8c41444091218c758fae2d2bd635260200ee40aa407253d9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-155149-7c9eee1/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8853bbd52d1297f68d36bd893c3fbbe3250d5cbc077698a3e7da1ff8c4a9a2c"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-155149-7c9eee1/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7d44e69d57a370a151fec3b13f28db637844562049780bbfe6879e307ffc87f"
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
