class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.08-121105-be79b2e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-121105-be79b2e/nav-pilot-darwin-arm64"
      sha256 "dcd0b5f91a35cd2eb765c7ce2dbb23d286bf172f20b465728bbf7a260a601ad3"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-121105-be79b2e/nav-pilot-darwin-amd64"
      sha256 "8fdd8320f605f5f9ff0d0630fc21973012576bede75d4b9812dde0db591fac4c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-121105-be79b2e/nav-pilot-linux-arm64"
      sha256 "7d5f9a0cbbe1718aae0a10203c062e9d71876c244b19e485b18e45b56f76021b"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-121105-be79b2e/nav-pilot-linux-amd64"
      sha256 "504ba4fa1969e0e9431ac990b08d14baeeaa21e6df5325f2e322dd6f7aba6d53"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
