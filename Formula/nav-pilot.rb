class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.10-113753-c85f961"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-113753-c85f961/nav-pilot-darwin-arm64"
      sha256 "ce669b4e0e41a1aa82cffcfdda184c29e0a54e4b4f33c64c7d26e34a2af464cf"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-113753-c85f961/nav-pilot-darwin-amd64"
      sha256 "1955f3da28c411fe32b3cfe6b4a71fbe3555a8b874bf1f12a279a8578367c8c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-113753-c85f961/nav-pilot-linux-arm64"
      sha256 "5f7aa4ed0d30a10ed96aba34757da177540960b26953b41d6215360ef1d95da0"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-113753-c85f961/nav-pilot-linux-amd64"
      sha256 "83e83e019585c931b71e9e98bfb59e8bc440d33efb89035309e1e8fb09f69bc5"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
