class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-002233-1a1da4e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-002233-1a1da4e/nav-pilot-darwin-arm64"
      sha256 "a3c7fcdad00cedf902f89e580df8cc349fef67f2d13a7ca3902a28fc09df11d1"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-002233-1a1da4e/nav-pilot-darwin-amd64"
      sha256 "1415f9cacf6d40d630024a5d5b1a68039132042d48086d5e8764be3723cc6959"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-002233-1a1da4e/nav-pilot-linux-arm64"
      sha256 "bcaf6582586e82beb046d147b97ef9ca0f2ca977d4f25d5a3be43f4750cf7acf"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-002233-1a1da4e/nav-pilot-linux-amd64"
      sha256 "16de7aa679629690bbafaca5cacb391726f72b644408b31021c5107a4d3e652a"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
