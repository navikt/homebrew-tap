class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.06-193600-a2e195d"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-193600-a2e195d/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "ffbceeffd7bc44e05e5e4c0de13ef665545588a9b3c39fe4f4c56044a180a960"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-193600-a2e195d/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "dbc863cde6fed534d28e0eb57d38ce033e496f301df601edc62cc3e81b0e10bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-193600-a2e195d/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38848f77d260029be73ea02634c0671d3f998b9923ca9b86bdd5a1c75530f833"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-193600-a2e195d/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56fee3f23b378a3c82ecb9d3d284656226d6ea28a5e36861510fbe1385eef4a4"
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
