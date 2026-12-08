class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.08-152623-573d1bd"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-152623-573d1bd/nav-pilot-darwin-arm64"
      sha256 "61829db6957058abba5f245fda91de346009c3fb3addabd87e612dca8dc5f61b"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-152623-573d1bd/nav-pilot-darwin-amd64"
      sha256 "eb349a7ea3403fbbad41258965bd0ea12ffa52117933a1235b26f2f582cd3b6f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-152623-573d1bd/nav-pilot-linux-arm64"
      sha256 "03e0f02c6755dd0fb62274520b58bd22204c4c408cf05545762162af1709b210"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-152623-573d1bd/nav-pilot-linux-amd64"
      sha256 "f9468097a2e29569718058ad34859890e4a5a2a8c453f2416806b95b063f42f8"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
