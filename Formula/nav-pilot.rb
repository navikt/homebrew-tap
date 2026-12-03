class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-170140-35c62a4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-170140-35c62a4/nav-pilot-darwin-arm64"
      sha256 "d3e4d1771f2898d066e6f6555359936b4e9e4c76251d1abe32f9dc0845c619a3"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-170140-35c62a4/nav-pilot-darwin-amd64"
      sha256 "6d4563b96e0732c320dffb2ce225d3de790100c4b56cee629a2329276711c91f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-170140-35c62a4/nav-pilot-linux-arm64"
      sha256 "7953dac081eb396b89c7c4ebec4db54b3d7aabc0c52a9f1d4c37107b6c6e15bf"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-170140-35c62a4/nav-pilot-linux-amd64"
      sha256 "7cdfb5a44847da9559d71b2b362a11f87840f7b58014dc648c12098f6b9d67c0"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
