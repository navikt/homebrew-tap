class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.07-155323-92f2018"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-155323-92f2018/nav-pilot-darwin-arm64"
      sha256 "1da93729c6a4aa88f2c9780ffdd3915600ab2c23b526145531e72bdb70eae798"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-155323-92f2018/nav-pilot-darwin-amd64"
      sha256 "39b1dc5b9a6025cc4480e4007f2bb50596dcb4cbe19fcffd0491f0ab92ad82a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-155323-92f2018/nav-pilot-linux-arm64"
      sha256 "783c3f713eb35e56ea455ab4ef7a466a76d31e58daf641a53fcf54802375dd5e"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-155323-92f2018/nav-pilot-linux-amd64"
      sha256 "780f120465685183ebb389e13cc354ddadd450d7cf5b717a7a6976675bdedf9e"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
