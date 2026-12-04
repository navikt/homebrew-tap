class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.04-185523-72c8043"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-185523-72c8043/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "191cfbfec5ca67a120bde7ee5c65b40286991a1dec1165644fcab8db0b16b26b"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-185523-72c8043/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "bebc282933cdc07a20517e346b2b53a389de9f51fced4567702f4d7e005a09f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-185523-72c8043/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfadf7823187113cd5475e48a0a4ed027d7267689c7833f66e18059504b20244"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-185523-72c8043/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8b8d1229ac3783cfcc0b1feafbb8557048be07d584274822edaf936359e0a68"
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
