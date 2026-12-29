class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-200339-d8cbce4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-200339-d8cbce4/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "94ab740b27ca2de5318e59803469d71ec659c50020a1c2b1eafa16e99c45f967"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-200339-d8cbce4/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "75ca0ea396dbc0ab51dfa8b477044088983b0a99378fa46e4c81b3f4bdc12624"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-200339-d8cbce4/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a5cf5e02c90aef64170d5e1ef44ba1a0a3813f52b6bb700391590c5bdf93b08"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-200339-d8cbce4/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7287092e264741d93093d22c16d693bf6e85d8acc5e09f1d3f358796a9e4752b"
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
