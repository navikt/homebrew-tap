class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-123108-8b949c6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-123108-8b949c6/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "0c900249f19f9f8e80f39a0cdd36ee17996edca38f5670b600ab1e1d37c7b4a9"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-123108-8b949c6/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "d424724701d4c8ad5d41149d05ed306c5ac8ff7fd2ef65a73473becbd53889af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-123108-8b949c6/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4bf7dc2d78c80432cf441a472e215e2236046bb35dbbb5645071a46e4d2eaa4"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-123108-8b949c6/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fdcc2ce618c250358bd644b4c81e6758f3ab09d2cef68267ce02e53cd0c751a6"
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
