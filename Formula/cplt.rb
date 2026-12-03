class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-181633-8da3af8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-181633-8da3af8/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "dfddd57413eddb6e2ff01d88ff463a4792b64ffdb35ec9d18e2f8166278b8728"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-181633-8da3af8/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "34bb9e7728f388a4f67f2f3c764a1df3ff4b11ef2f3c96b945fcdaf4763f1492"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-181633-8da3af8/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5612be6d9578125e4f5c929c91717fec64a4c734d54791469247134c3952f30e"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-181633-8da3af8/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6142ac4ca276fd77d77a22b57aceeb36af1d464515f6a591fe2f3160669384f"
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
