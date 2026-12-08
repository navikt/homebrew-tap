class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.08-075240-1676459"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-075240-1676459/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "9b96c79cfa2b71a851f5b4ad64eadab7b6a536b3e1d1158cef358ba221235363"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-075240-1676459/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "e93ad66e50e09a5b7dcde8026697ac5548328d59b2f4304fc1fde995052f0ec6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-075240-1676459/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "710c69031d88587b8228107e6b03ccb15a4ff335fe1047f749bf7d1da619df3e"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-075240-1676459/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b059a7b871a9d2712217ac901f669e5aa8bcef109e078cc64dd9bef06111f2e"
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
