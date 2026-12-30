class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-153049-9d45c4d"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-153049-9d45c4d/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "df6b05a666b657f6f89e303cd954de5091902ace3db8dfabf9224a7fc5043bb1"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-153049-9d45c4d/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "016bd4a438b6ab0d003d0e323896457fe36c0fb218af061ca889ff76b5cec3c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-153049-9d45c4d/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9db6952a9ea204f2dcfa669ab3d52829cbf031600f89afe113650af585cfd25a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-153049-9d45c4d/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf5d34f395717cd053ad5d73c29f7265130aec7645bac209e7f27d079b0d0cd7"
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
