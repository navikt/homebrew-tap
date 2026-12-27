class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.27-231356-83fcf24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-231356-83fcf24/nav-pilot-darwin-arm64"
      sha256 "9d8c7677a077f3d892db7356d0d64435f05673f3fc54abb01d02224c5c7a7d1f"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-231356-83fcf24/nav-pilot-darwin-amd64"
      sha256 "48ca9f7788b5068401b74c84f9580b2b453293410fa540132db780dbb1eaf1e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-231356-83fcf24/nav-pilot-linux-arm64"
      sha256 "0423392e5833d967afe3d43771c16e6ff7db172a44b0d22dcbc2c62dc0c7e0ba"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.27-231356-83fcf24/nav-pilot-linux-amd64"
      sha256 "830383e0a523f304fe1dfe983a6fef4a2e4f7ec692ecfc05f977a372242bf7cd"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
