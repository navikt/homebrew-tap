class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-144623-a8f1d2d"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-144623-a8f1d2d/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "202d7c789be70dc215f89bd61ea6918c0210a41ebb1ae7b522174cc7eb43ac16"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-144623-a8f1d2d/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "e75005bff017375c435beec92b1204647471f866f86df73e6ae719d4fff55393"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-144623-a8f1d2d/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ec8713624be154a51d2244a9fd6f0593ee275c72e8c9c0bf8d6bf443202e347"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-144623-a8f1d2d/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a32ddd3109bff20f990ea06fdeb27889397e759a7a4885ea35f1f7485774ee96"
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
