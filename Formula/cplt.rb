class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.07-130416-390b13c"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-130416-390b13c/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "12c784810ed0f8341bc0849e1539e54ea7b5c1009ffadbc3bc92147e17443575"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-130416-390b13c/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "bee886ee8f9f6bfbd1b64ed29df2a82e2a73ccf9fdedda727f22d6d9b85990bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-130416-390b13c/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71cac7fa20b3e408018ffda9cc90bbcea0b352078804e4f66dc62730c72f415e"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.07-130416-390b13c/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f8bd1f1e33275fa9128ddd3710f30ea3fcb9a9cb22e74a67ef2d17e213066e5"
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
