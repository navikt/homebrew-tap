class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-175247-2991688"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-175247-2991688/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "b565eef11f09438743fb8fd0509636535ed580a11f6850f747f5605f7c84302e"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-175247-2991688/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "34ae4802a4ad0cde1f82c6626a3e1b62a487192d64c3708de55488d26c06465b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-175247-2991688/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7085c68257799efaaba5fbf1f348ca3f4dcd2e32b91ee31400a6e4f6d42f7ba9"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-175247-2991688/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c014777a57f1a0288002610809df079d4c6767669810ad5410048cc6e4a10bb0"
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
