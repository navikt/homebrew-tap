class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.05-183255-d0c3592"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-183255-d0c3592/nav-pilot-darwin-arm64"
      sha256 "acbd33d0e0fc9a8b4365c914663849a3467aaba78d28f541c8afbd9a6b2a3719"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-183255-d0c3592/nav-pilot-darwin-amd64"
      sha256 "ced33569270698aa0daeb543094e3c5831c57ff1eb81cc7f08ae6f31b521afbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-183255-d0c3592/nav-pilot-linux-arm64"
      sha256 "05380c7ffd573d098db03e45140c4c5682cbc1b0c2587a222ba432fa6916dc75"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-183255-d0c3592/nav-pilot-linux-amd64"
      sha256 "dc2e4223ec1f7339934852737e7478c2c9df86ab69769a86c2b4a320cb8094ff"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
