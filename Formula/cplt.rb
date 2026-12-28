class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-164819-d0611c3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-164819-d0611c3/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "d7adc775f31ea3bfae9a4aecf7982b902393ba450e6690f1d008ab0060b89e89"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-164819-d0611c3/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "77ce472ae3641b02176f867c57cd2acef9f5fcea76f62b9bfbabbdae6be5528a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-164819-d0611c3/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "059b8b0d2632f56152a158e981848f552c0f30767e58fa289bf80651e1a9777b"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-164819-d0611c3/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "894a6e947a72a754f38ca530571b58bc797fda9b13c3a0162413cb177d205585"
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
