class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-185613-b0beaa3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-185613-b0beaa3/nav-pilot-darwin-arm64"
      sha256 "2160ea8e03c25ec5a9d47c749b614c60d6e42ba1b3cc9cbbc2959d77a128e323"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-185613-b0beaa3/nav-pilot-darwin-amd64"
      sha256 "a86988f116559d853077a345f8b49e554cbfe94adb533baffe1284d1a1ce43bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-185613-b0beaa3/nav-pilot-linux-arm64"
      sha256 "3c4a8e0e3c0dbcb6d3e57e1f0db46431614c37889a321b8f7953778159117d6e"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-185613-b0beaa3/nav-pilot-linux-amd64"
      sha256 "fc0f8fcdb06576495f69129e43af25e9401cc4787b463b396bd55e9e6ff94f10"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
