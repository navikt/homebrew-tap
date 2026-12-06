class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.06-083536-daccffb"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-083536-daccffb/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "e9debcb518a42ab4ebf52c8a1f74861206cac704ffdd02c3c51864dbcadddd70"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-083536-daccffb/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "a0f25bbbca7575c5a8f80e41966aefccd23afe6250742796f6b2ea0899c8605e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-083536-daccffb/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d08a127803a7f0f1d18b0a2f24bbea3746d5c7d971a0c3ec87ef8480a2004a3"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-083536-daccffb/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "829f8d4e15072c636c339753e7a6755bff35fe9adf4e34653f6042c584f9a4e2"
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
