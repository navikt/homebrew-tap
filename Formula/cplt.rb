class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.04-194427-4e608cd"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-194427-4e608cd/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "1daf69772d7dec7982936419e6c9c3306967af10cf8416e7d51e31d3ff9d3270"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-194427-4e608cd/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "cf5bea87e99083f5d4120333803e3b482016cbc5caf75b4bfdb76320abcc5c8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-194427-4e608cd/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06f2bd596b6c3caa81e2c966b450f9a84712603073d5d13a71b38172c482568f"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.04-194427-4e608cd/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4923508dc1d3867567d9e0fb749810282c59211400f7c495698781687c3c696a"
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
