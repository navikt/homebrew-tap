class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-074054-ca58a7d"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-074054-ca58a7d/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "c4a85c9a393de626ef749fbee2543437afc8e2870e8218fd1c979212d9cd7c50"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-074054-ca58a7d/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "d4a7ce713884ec09e639162b6bb74ae31b80cc32ac46b97885a8617d7c0fc902"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-074054-ca58a7d/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0ac20d8adbec66d465a90bcee43a411746ffed2392b143a3e625c93546e824b"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-074054-ca58a7d/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "815cc0dd11b6279a23832ca1719ea796a20b4b96bc9ebbfdef2b5a246f30f5d6"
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
