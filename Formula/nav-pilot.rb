class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.10-081902-cb0899b"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-081902-cb0899b/nav-pilot-darwin-arm64"
      sha256 "12b13d43a1f1debf28849290fa3e67c64ffcf43070e02c19b00694d26ca14ecf"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-081902-cb0899b/nav-pilot-darwin-amd64"
      sha256 "d4ac34e8104d5765e29005fb3d3547c49c433f404018f6af7988dfbabe811180"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-081902-cb0899b/nav-pilot-linux-arm64"
      sha256 "7651578be0685e4277ed458c15b50eafad43d086a7167a30c15004d398f6cdf8"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-081902-cb0899b/nav-pilot-linux-amd64"
      sha256 "be6d936cfeda8334e9a7d1d19cb2562fa1393d270209807a0c29af140dca99ae"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
