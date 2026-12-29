class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-193248-12c456b"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-193248-12c456b/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "839a12afc5e0049284e7bc0820c6b32908e6c1fa630506566eefde5e0c14bd68"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-193248-12c456b/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "e6ccd103919a7f7346d4ba8458afae18e0304d3a7599302a0f9524faabbcf646"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-193248-12c456b/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4166fd873b8ede59aacb218f62358819e2d7439487422c96433aa340de447e86"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-193248-12c456b/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e5c679180ed1c14adb219dae1b1cf6d2e9de5bcb332ad6e0df079ec3e18051f"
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
