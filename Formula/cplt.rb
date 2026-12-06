class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.06-223546-5845a0e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-223546-5845a0e/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "d1de9169a384a9d609eccedf94cce9dbcaa71360ca4ef62785127d143d7383a7"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-223546-5845a0e/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "ca2a1b0bf52cef888efc7f031ca4856509d626589ae67e72609ad892b5787c12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-223546-5845a0e/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a06361b6399b17b0f41f8fab05310b1672fe749a4078ad931e022ac4edb34c8"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-223546-5845a0e/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79ef4200aebcd54667dbc02cf8c0e8f02337efc06ebbc11907fb23edf0d79382"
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
