class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-143455-fa5821f"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-143455-fa5821f/nav-pilot-darwin-arm64"
      sha256 "ae87efe469653cba2b2088666b5a790738e0ecd998fe93e29eaa3ac00c5ebc0a"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-143455-fa5821f/nav-pilot-darwin-amd64"
      sha256 "f89b30b9ffb02f0bdbc1e6de441b1428c6e29d5f73d5a4f7938b9365e986e61e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-143455-fa5821f/nav-pilot-linux-arm64"
      sha256 "6d182470dc91baa8b7a0c1a1ef1f2539626667f6d94e81f120de0528f2fd3bf2"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-143455-fa5821f/nav-pilot-linux-amd64"
      sha256 "f764730e18d73315b6be4c989ca9d07a215c77f58a04e9e078f23f2b86af8b78"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
