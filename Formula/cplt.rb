class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-083817-cc933e9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-083817-cc933e9/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "550c3c11621d39e9fa39090ca907aeeb3ec0402f013296df13d248560c7f8a60"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-083817-cc933e9/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "b44d72660af0344750793231a96026a16d039685abd220307dc0fdef75f1603a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-083817-cc933e9/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e00ce81fd746aca983d73a6703a2cc255b64120733014ff3e3c9307dab2943c4"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-083817-cc933e9/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79fba6fe7be6039caefb57cd0e7f0c7d67f7e836d180ec88445f6a992ea1dbc3"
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
