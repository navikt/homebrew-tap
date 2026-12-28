class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-185553-ef91aea"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-185553-ef91aea/nav-pilot-darwin-arm64"
      sha256 "3d663803d82853e270e88905d2953bd25cd7c792fd40a7a7bea2a846d69733ee"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-185553-ef91aea/nav-pilot-darwin-amd64"
      sha256 "24b3edb6b61451321663d00f1b09868e49276c0952f2f564a0c23245de71d641"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-185553-ef91aea/nav-pilot-linux-arm64"
      sha256 "82c67cf69e3d05fbf7fe07ba52a455e6bbafc10e9601d89cb5a5a22d52032537"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-185553-ef91aea/nav-pilot-linux-amd64"
      sha256 "b2ef83d585923e607826209c9a93708d2e086f4196e480acbf349f6b7b7eca18"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
