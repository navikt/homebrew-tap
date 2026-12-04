class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.04-202304-fa4e3ad"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-202304-fa4e3ad/nav-pilot-darwin-arm64"
      sha256 "229cf8f5c40121d612a3f3d6c2454edecadecc245429a5e676ea323372955b54"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-202304-fa4e3ad/nav-pilot-darwin-amd64"
      sha256 "6eeaebd82f69e2baa495e69c2f3ce5a9c8f1babc6a4b1628638060ebf4851337"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-202304-fa4e3ad/nav-pilot-linux-arm64"
      sha256 "ae9c07f04c4a0d4396d14300fa08547dad99d3337a3a7fd2e24334642ca53b2c"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-202304-fa4e3ad/nav-pilot-linux-amd64"
      sha256 "e610130ccb27f88306b0c5e13fb293e6f6b31ac79f8c7997ad5c4682ca6d316f"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
