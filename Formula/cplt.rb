class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.29-084428-bb3a9dc"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-084428-bb3a9dc/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "94fd7b1bf13582349c0935fa4a09938c12f680fdd52addcc5a50f98cd0895aba"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-084428-bb3a9dc/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "319d4eb4b71e8574fc97381488ebfe1a2324e47feafccbf1851eb4b2f5725d2e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-084428-bb3a9dc/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4070e8cbfd7b6f43dc88303924197a96e96336bf11594779e49f31978dcc2d2"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.29-084428-bb3a9dc/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58a810541d7f66d749fdf4ae29a74b731d3d0acdbdceabf80905aa06ffb59e2b"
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
