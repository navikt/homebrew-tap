class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.11.28-220606-c3e85e1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.11.28-220606-c3e85e1/nav-pilot-darwin-arm64"
      sha256 "30e667d2ffea05b004613ca40028969da754377e4e42f31ca059876d103958d0"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.11.28-220606-c3e85e1/nav-pilot-darwin-amd64"
      sha256 "b4ca8f89a20af42abd0485f7e5dcd3c7c3af37ce24e0cf34e5b2b284ac22b3b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.11.28-220606-c3e85e1/nav-pilot-linux-arm64"
      sha256 "0744e3c045e46732ac44be24936559c42a33dbe69100296601a69f20b7994d5e"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.11.28-220606-c3e85e1/nav-pilot-linux-amd64"
      sha256 "4696f8e3af03bc2a8db961535b641120e53e5170e734ed93f2499ab96c483be6"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
