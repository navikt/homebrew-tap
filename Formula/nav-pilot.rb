class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.05-170346-c069825"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-170346-c069825/nav-pilot-darwin-arm64"
      sha256 "f45d56e03d025b883c61b6db3c4b62ecd3d0820b0f7c311e23ba0f12e98eb8f4"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-170346-c069825/nav-pilot-darwin-amd64"
      sha256 "83a881f62fca9d8b1e60cfc9c4c06bb2d9fb7f091105ec38cef4574ce35d31eb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-170346-c069825/nav-pilot-linux-arm64"
      sha256 "76db2899334455eef6b198b4d2c58ee019bb2833c1c18a72a5db0d6578eb1a33"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-170346-c069825/nav-pilot-linux-amd64"
      sha256 "57a4008f28396c4e96245a4019de517775fb6b828b473f51193a24cd51854831"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
