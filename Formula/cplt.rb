class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.27-235142-ef93f2a"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-235142-ef93f2a/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "b560f09252caa84ff2f2e93630ec184a9cd8a1fdd5c986a80dd815006936bfff"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-235142-ef93f2a/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "fc9379266b21ca35ebb4c253ad01c8ab9d339e748193e2ce495dc43dec0a170c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-235142-ef93f2a/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5fd4a936073684eb54ae0d3b1acb1cf15334ca7583a2ff871bead95ff02e977"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.27-235142-ef93f2a/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f144ad16a83e00f4e6edd777c42624bf158c420e993e3d3d5f143020d6bc11d"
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
