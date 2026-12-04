class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.04-183727-6c6bfaf"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-183727-6c6bfaf/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "aef1913ab6937e685536c61784fe31e0709387c33569f6cba42d0b02ca58282d"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-183727-6c6bfaf/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "758d1adffaa646e2f65a2284eb3c2c879b3228c364dabe7231d24491b1fab7f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-183727-6c6bfaf/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b436849ebac074edaaf67778901bbfdd40244f487e470e04a2bcc813f568d224"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-183727-6c6bfaf/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d945af908a792556c2ea2ec61ebe959953a6071efe54cdd7252a7fcca68b21a6"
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
