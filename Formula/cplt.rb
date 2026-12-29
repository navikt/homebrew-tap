class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-234628-041f57e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-234628-041f57e/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "cdecd23e6834661ca5b01e0baa47fae11d66d7f4edd9345f0ff5053216d0048a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-234628-041f57e/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "096308f60f414e44980cf0172aadb2cd62544540021753330f8783a159428a24"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-234628-041f57e/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c726ea3596fd6f3b662c59a061966fe4a200d598cb99351969d58875120b400"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-234628-041f57e/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68756dc24ec38615e2feb3dc25c9463cea2c6d05862e552f5d3fee8f3e30b72c"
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
