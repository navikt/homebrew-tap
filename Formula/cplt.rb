class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.11.29-065619-107cc5b"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-065619-107cc5b/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "c6b648cc2f0b07c2cda283e7f7a8d52dc6ec7fd7791dd0042cb5706f69aee626"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-065619-107cc5b/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "cd57f7d2f18891b2c4641974c577e0f7ee867ad44141c76f6fa4ff3e5234b72a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-065619-107cc5b/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ba12dc48fa56fb065ec0660686e6fef65455b8dd49526a95287fe8fc42fa5bd"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.11.29-065619-107cc5b/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a99420a6fbcc9b084feb63585751c0c9b9538fc8d1097a377102601ddfbb885d"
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
