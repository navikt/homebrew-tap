class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-104315-773088e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-104315-773088e/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "42cd3d46ee0a7b416d9bbef3d8c0f11175345fef47171f8605a31127741ac68f"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-104315-773088e/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "0dd2ab18fa09e4b171aaeacae21188b42158312fbd08cefa6b2aaa7f82e491fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-104315-773088e/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1978ffad33ae2b1dec29465d6bb84de85cbf983147411176c573df2202540526"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-104315-773088e/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc351aea6827e14ccc29ce6c7c59c77296c244841d78a1d46f04c8d2f4adc394"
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
