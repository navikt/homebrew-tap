class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-124332-8ed50d3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-124332-8ed50d3/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "0fd8605591b099f1f915e5b71c4c9f6aa27fc5ba848b35094710aec203a7b433"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-124332-8ed50d3/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "ed3f3516bed1bee0d8a9c901060546d2cac0ab966d4464bd593086e5b8bfbf7a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-124332-8ed50d3/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "076b57520e9e44cf223c21f2da13bf7069ae0c9ee09c83693729a7a1e5f34973"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-124332-8ed50d3/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ce521bb53faed68ac74133ee3f1a03179543d2d3214a09f36183e4c9fd3df20"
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
