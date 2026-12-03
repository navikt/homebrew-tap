class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.03-142228-aa022c6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-142228-aa022c6/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "41d15759965d5673b4d1e05ddc401412efe3ea0112c66b68fb685b6e36da757f"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-142228-aa022c6/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "b4a99e7c793c684d364a0808e5f624f45ca2e368f389af5938c2888f3c36ff7b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-142228-aa022c6/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97a4aa76c8b963b26a8525aa48780f6d3dc397c6816e452f4227c106f33e7566"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.03-142228-aa022c6/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3a54e581d259af4fb396656b0fa9782ad13dc2fb13cdcb31df20d8a53f1342f"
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
