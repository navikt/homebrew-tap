class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.04-212014-49a8cfa"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-212014-49a8cfa/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "716a5fa55078f0d464bdbd5df854353ae02b9c62045c65987ee389ae1b9e3375"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-212014-49a8cfa/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "15a92d40c1489a81ddb2865a2c619a94a20e3ca7b7a59ee1a855ac7ee0bdecda"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-212014-49a8cfa/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4a102a77f44d3d8b885ba4a8fad6ca244f5c5cb8a62b2122389a18c6072cbe0"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-212014-49a8cfa/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc9fb6d42f37c6d461fbe3a772a006c463a1ccfe365473cdd2cc3500a015af0a"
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
