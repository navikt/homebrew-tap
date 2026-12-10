class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.10-082353-c1411ff"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.10-082353-c1411ff/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "02119a9b975d4d7df42026777bcc1375ca23862bf5a608e58832e33b7cb8bb7e"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.10-082353-c1411ff/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "9cfc77210aad94a32fc5ced7423656b0c812da9f3793552a3d4cf6f1bbbbff71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.10-082353-c1411ff/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a0337e2f73f00694b8dfb562d5f0e1300666f74bc1d8f6a5b34370660098890"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.10-082353-c1411ff/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92410163584a9cd1d138aee4f09160350c55fc48d35a429f139655507c8ca097"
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
