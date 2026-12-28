class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-155952-c2d1de0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-155952-c2d1de0/nav-pilot-darwin-arm64"
      sha256 "77a23fa1f376af2838252f85269d064f691a3aea16c13fef505f30f290b7425f"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-155952-c2d1de0/nav-pilot-darwin-amd64"
      sha256 "647ffb2c9e507fc13bdace36653c1ec59fca26fb4520b7830fc00b72222b3ec8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-155952-c2d1de0/nav-pilot-linux-arm64"
      sha256 "e6d04220f46156fb5e27d0e6e8f3292d6cde1908c635778fd2c88198e53e81e2"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-155952-c2d1de0/nav-pilot-linux-amd64"
      sha256 "205c68ffaa35ccd4e0be8843752b32e8fbaa6bd1a58e2e460886ff01bd63bbcc"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
