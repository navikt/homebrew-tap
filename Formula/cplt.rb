class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.06-165437-1707f6a"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-165437-1707f6a/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "ee9e656f665ab7094e64215c47b7b11b27c12ddddff8be7fc23177c35b52f22a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-165437-1707f6a/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "95320c02db9321068ca5a234af0600ba39cc5cbfc380a2a211946b7e561ebcc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-165437-1707f6a/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c207768ce13d849bffaedb8eb708b58963745a5d13ddb67f9c580622dab1487"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.06-165437-1707f6a/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b8ec90806affca8936a457342aba649a1661e75f6b2d6095198295fbc240ee9"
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
