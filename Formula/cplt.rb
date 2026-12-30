class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-083714-42956c3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-083714-42956c3/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "8c9886a34a9d391e97ad69d4d34bfc80488bb4e827095e66e1720595a12a97c0"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-083714-42956c3/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "daa254f68600c43e2adb2df08e1debc099300d4ff514bb7114a7d47b97c6cd85"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-083714-42956c3/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f551e9e8441ae41c7ff7d2ac0e60bf12163424f2052557ee2a78f295762373e6"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-083714-42956c3/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6018ef83be2a97c403e8e7bf6040d340db45dd75863efe2281b9710412d6c38"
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
