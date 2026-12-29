class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-235110-7f4ba73"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-235110-7f4ba73/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "73655b5b7c7c2dfb711a0c3ce8bf15af6aa537f9f4b0311d059fe63d26a5707f"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-235110-7f4ba73/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "e8c8ea4a2dbac98a243ab8e00457eabf62b2979fb375ac2743b16b748617a371"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-235110-7f4ba73/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c437069ed5bf352c0a31a2cc6700f45c40ce461a0572cb4de213f5f352f6c3e2"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-235110-7f4ba73/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69d688dc3b02159d50c26cff5cf80e2f58060bc6950ed3b35330c981cbe6fc43"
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
