class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.27-230005-78c64bc"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-230005-78c64bc/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "07047091d16d07c296f42d01d7a1db28b6d650d6cfa19d567bf58a03d6014b08"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-230005-78c64bc/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "2f5acb769d476907598c47473655bc0efe89224a7a42efe8e04bac1fdda61d6b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-230005-78c64bc/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fde3c28552ccc64d7406bf4dcd2d4e8ebddb3325c2caa4f8619a321840ebd90"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-230005-78c64bc/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dde2f3da337b51e12e2c3cea74d0bddb42ab6998b34fa4c83e011ce3fe24f625"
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
