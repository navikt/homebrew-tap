class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.04-202134-e7e3af8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-202134-e7e3af8/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "3e5a4c1fa8d594cf51f16bd2a397eff7ad32ac7b2103ad33dd97dbda3003af8a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-202134-e7e3af8/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "ccdc05c4cd0a4ce7b6b6409ac6e305dd2a186a15fccd265a574f4d32e0c2a365"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-202134-e7e3af8/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d90baf6ff929d6cf841abc9755f7c86e32d2480e223162a662b934a8f5eeccc"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-202134-e7e3af8/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7f144812b2766fd88dfcdbba99665425820c20c368fa35a3d7958131ce5bcbc"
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
