class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.04-182113-91efd10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-182113-91efd10/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "0c61f97d5e3a89b66d00ad0f78e8f78d980bae9534cdbafd77a149368ad4c37d"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-182113-91efd10/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "0916d902a572a33199834a3234813779704b72e6f887f43053d0f62eb8c26183"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-182113-91efd10/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba2b36d060b6fb810540668e60954bb19d663a4cf57dcbe9c099685a621a35f9"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-182113-91efd10/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78a5d141dad2ebf4bdf5161214e6912e95c77f0240d62da3ac360926032d747a"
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
