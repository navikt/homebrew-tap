class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-111403-55ab5db"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-111403-55ab5db/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "d4c2922eaebc6a0d7441216b7474b52aca5604c7caebfaeb82e593f15109728f"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-111403-55ab5db/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "22b17d266fc22efebb53d46f88f9978e31764cab447dd31269c16b56034d6a25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-111403-55ab5db/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef6457b343170d850e6f5ca11eb27b8fd540b2ad57a3e3446e164769d542cd20"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-111403-55ab5db/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ab3839db09aee753b51b0a63f480b3879ed563cd3431a126b4dd2145fffa494"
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
