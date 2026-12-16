class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.16-142805-73d54ff"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-142805-73d54ff/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "8169c1c6de7c6982eddff601057aa537bfe3d09a9705bbfa3b77ab675f148e46"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-142805-73d54ff/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "afbb460d594acd132cf0c6f6a0bdad6b49329eef0dc31db3e552e4d58a6a6749"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-142805-73d54ff/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78d5d5f0b859e8b4e1c2f3c74e2ec38c9e36f54f9b5c23da2c6bd766f2da6c67"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-142805-73d54ff/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b5f9a86b395ecdd881c68575fa2b6b433c2b96cdc7c0eeeb6854d249c2e346b"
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
