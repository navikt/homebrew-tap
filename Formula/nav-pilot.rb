class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-131329-0f356b6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-131329-0f356b6/nav-pilot-darwin-arm64"
      sha256 "b8e40fbfb5ec0650f3add0cc80eca410ed600a7b80b30bf0342be2111469cc00"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-131329-0f356b6/nav-pilot-darwin-amd64"
      sha256 "bbcf746913554611915567b70af2036fb3e7116ee07bded319f4bfff6506b3ea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-131329-0f356b6/nav-pilot-linux-arm64"
      sha256 "8ec166269f8b998b25c78dfc4dccb3241596409085c5f99bd3502e97bd8b8216"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-131329-0f356b6/nav-pilot-linux-amd64"
      sha256 "5825957125f9a8c542113bf7c7921118e417d99463b5477c9b12b0a10d319eec"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
