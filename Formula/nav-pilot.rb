class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.27-215828-6cd2f64"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-215828-6cd2f64/nav-pilot-darwin-arm64"
      sha256 "1281f6ecdc442355605b619be65a3a1d69d55d48319edc36ad2c3650e269e46e"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-215828-6cd2f64/nav-pilot-darwin-amd64"
      sha256 "f3b78adc283f7e30d7e199d8f96662da77f5b956abd6616a15be1ca6689a8208"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-215828-6cd2f64/nav-pilot-linux-arm64"
      sha256 "a454ecc37b3eda6c052153ab85617a55846c7569b192fefc2a2d68933d3a84bf"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-215828-6cd2f64/nav-pilot-linux-amd64"
      sha256 "51aff010c63c69abd070a39d26d8e81db50a0c67bb143da9f803f78a0f28fe28"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
