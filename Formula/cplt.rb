class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-135329-7604184"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-135329-7604184/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "8414bdaf9df8e0229da35709249e8b8ddf737486a70b8392dd8010bbb7d3e99a"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-135329-7604184/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "104a2d6836c5e1f5e4efbb67306b23f0f1b519bd4d6bf92c565fc08d89e7bf96"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-135329-7604184/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f481477f5418a75bf1ed5116a21c1b4400aeb0a84dbdf191eb9f993fa1b403cc"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-135329-7604184/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "014aa639ae8adc9c5424143372b6451606742a4d9262c343479d98219610dd80"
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
