class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.08-152505-911ad70"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-152505-911ad70/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "ced1362a5b3196868b2ef1d8c9d982fe2d5a182952302118ef52b0272cb57fe2"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-152505-911ad70/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "3fff38a9721c28eab51c44372b9b64ff6bd4f11a5104050190c5cf3a7ad8ad96"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-152505-911ad70/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e93ae5e2b67402eb0efc732a18e9818330d27cfa6a9d4be76b2965a4510e9991"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.08-152505-911ad70/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0afa786d5296dac9740cc31dd1f28ab6ea51e22d423965108a13d3df96e593ee"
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
