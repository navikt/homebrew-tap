class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.02-210110-81afeba"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.02-210110-81afeba/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "1b28d68eefa3d1b505f226d22186529fca067cfbff67535bc5ae302fb8a2eca2"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.02-210110-81afeba/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "eec59782736b985c246bd55cf09ed2acbfcb8ac72ae471cbacce3469bc20e675"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.02-210110-81afeba/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "419264aaa9add97d0bdbfbb5c74c474326d1c92b02fd70c0ae72983bea97a68d"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.02-210110-81afeba/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1310b0591f3e4d1d505b61b4deb380b5ef95898fc89d699304b8e0ff6081fadb"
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
