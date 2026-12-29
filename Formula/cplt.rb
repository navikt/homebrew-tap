class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-175433-181bb8e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-175433-181bb8e/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "ac031502a086e600d9dc478c1fe7ef9a1795a5a0884fc3d45d0ef95d2b9974d6"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-175433-181bb8e/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "7b78728ab107005aecd9b75d894cd692841dc473f6644945238b1881d3ee7f86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-175433-181bb8e/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71403bec9ccc0d7be835486e8745f8ad8188e840272b9c7771d169256e7e2a40"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-175433-181bb8e/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee93f7bceb315dc2b18a352c286f0ecf0715b8a22100f99de483d5b18fa652ba"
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
