class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.09-222321-334b68d"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-222321-334b68d/nav-pilot-darwin-arm64"
      sha256 "d3fa9e31f715838126b5c6bf0eb9bdb4db4ad763c6e94a1ec926f8941e99120e"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-222321-334b68d/nav-pilot-darwin-amd64"
      sha256 "85eaf666a1f8d4b5571764c2c32483de09f18a822c1fb810b73963fcc195db35"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-222321-334b68d/nav-pilot-linux-arm64"
      sha256 "e85a6c76086d32768a5f8597f7bbcdbfd2aa736f9e19bf273f4e8156f37df440"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-222321-334b68d/nav-pilot-linux-amd64"
      sha256 "debfd2594ab77cf9e9edc721a45bedc29fd70ad54ddc1fe08112d9294dca6d67"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
