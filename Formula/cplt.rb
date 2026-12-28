class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.28-134058-c6138b3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-134058-c6138b3/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "2ad626cae5daa0a040e7927f6458cec2ea00ef844f309586798ff214b719e5f3"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-134058-c6138b3/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "ad6b8b66278a23e251a982ebfb90729e17f891fa91af5c2152b7d20ef9a14b4c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-134058-c6138b3/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a520b7c67819a1fc7f5bcc2c815471df197274a658d5f21431dfd7cb6d33cde"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.28-134058-c6138b3/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f01d6623cdb39b430601818c08cd723e75eefe41a2d9b50ff89854ac737d11de"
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
