class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.16-140217-4051e08"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-140217-4051e08/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "40d75efa3a87eb22ed10d2687e0d06f93228021d7485def9ab0cd51166c0f2db"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-140217-4051e08/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "f9b58d836bc977ceb52d83330f97efb36d5dc37b5575144315d437102ae04e8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-140217-4051e08/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "075277ceb076cd47f47cd8f3c7ca9e2b326351b76fe64fd713cf372b3e0d4288"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.16-140217-4051e08/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5c1cf2e2e7b298dcb4c8c6fb70c760ddd661323677a2660036ecd1bea217c3d"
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
