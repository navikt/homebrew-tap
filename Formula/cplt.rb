class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.08-081233-8c7c175"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-081233-8c7c175/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "e924f127f9e4463480502fe41f7d36898a16e54bfade191da211a3406c03d40b"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-081233-8c7c175/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "01dd44afa8b18268dce10bb8c88e09afc96283351915cd15a43cb024a23edc12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-081233-8c7c175/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "453dd53d972d1aa28a75c4ff362edc2f527474ecb58aef0dfb9c690211be9883"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-081233-8c7c175/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6695ebfec64815d7ff8534895a034f89ca8a9deffd2f744034532d391b7f534"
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
