class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-113859-cd511f3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-113859-cd511f3/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "268b0ad5b95cfad8ba39d229e888a3c5b8ac21111ad3039bdf1c109b403958e7"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-113859-cd511f3/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "f03ed55612cb28fb136f63a053c03c948e40710a1b29cf36c27428be8f4b901c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-113859-cd511f3/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5a07aad255a5da29a9e4c0648f4a694199a1c2f7888ea06988fcc00206cec8c"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-113859-cd511f3/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "905b62ea0e86add8be1a2102f36e5908e1492069429c1ee7950763b7ccc7dd23"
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
