class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.10-103120-051b434"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-103120-051b434/nav-pilot-darwin-arm64"
      sha256 "c6538187dbbcd54974596a3f555d58588b8e8f819c3ff35a1afd7e3e992ede88"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-103120-051b434/nav-pilot-darwin-amd64"
      sha256 "2bf9e85c55076d17c15d2ffc7d8648fc31c90d762a16b47f50e461ae602ad8d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-103120-051b434/nav-pilot-linux-arm64"
      sha256 "855c57900fe09d83cc05b594993f313cdcc866da46f50f7422563fc8668a9753"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-103120-051b434/nav-pilot-linux-amd64"
      sha256 "5bfd36d9aa38dc7389f5fd7ccdc56cb57acd77910aa473b9ca1df1a5ddf41e8a"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
