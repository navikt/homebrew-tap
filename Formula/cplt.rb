class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.27-223150-52ac3ea"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-223150-52ac3ea/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "b2ab1de9b273d86aec91d52c6bdff9234244ad2802f2423904217aaab6f95354"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-223150-52ac3ea/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "5c3d123f79ea47cc4082d1a395ba6476b0c0706a5e6fc5f3ece7f9731f715b34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-223150-52ac3ea/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c72ee97a40aad6c50d52bcbe17663af744668d9a9bda4f703947484439ac444"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-223150-52ac3ea/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83ce9ca33c74647c690a025b46d11673c410e5b0ca2b2ef190abc3f19c3962d9"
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
