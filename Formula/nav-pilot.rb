class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-105626-157df27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-105626-157df27/nav-pilot-darwin-arm64"
      sha256 "8f841edb991e4e598d90eb24b687503df07284e9ff190f39606a05d31ce7e975"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-105626-157df27/nav-pilot-darwin-amd64"
      sha256 "29296b64df5d58ac2073d4ad19baf4470d731537462193432440cdcf77a343aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-105626-157df27/nav-pilot-linux-arm64"
      sha256 "5dcacd838778999d177b331bbd7200c11778f3733ecc49a3f155b7d11b67c2f7"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-105626-157df27/nav-pilot-linux-amd64"
      sha256 "33c42b1117593e769fbe5b3dca2eff879b7d18439fa7b8b7222fbce49b687b7e"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
