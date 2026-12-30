class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-155147-487f6b7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-155147-487f6b7/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "8be4915b627cf612079f99474806e9edaf2728809ad550dccd915df301cede14"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-155147-487f6b7/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "a1a29d3161e3a2bbfe9580f48f1a6bb7509912e2003c906df668abff67850a0a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-155147-487f6b7/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5754a3d747f8bddf3cb34479f060aa4128ce53951cb7bdeb37b760fed48207a7"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-155147-487f6b7/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b891d8354e7d02b105b244747f1b6b9a93215cf74414d69265d7a32ac23f4132"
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
