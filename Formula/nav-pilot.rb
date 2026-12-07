class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.07-163422-5a156bf"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-163422-5a156bf/nav-pilot-darwin-arm64"
      sha256 "c3ccdd221adbc8c03a522267385c4b7628969361f667aded600a0d8464cc6298"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-163422-5a156bf/nav-pilot-darwin-amd64"
      sha256 "91f3fce9ac1d50cccbbd3cbe546676f25592df84b7c77b8d84c85ce94eea07ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-163422-5a156bf/nav-pilot-linux-arm64"
      sha256 "b8991808df420fd5ffb7913d34a86c8cc3b9983e629334c434c41611811862f6"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-163422-5a156bf/nav-pilot-linux-amd64"
      sha256 "9d131a2b7ddaf8a2e45153d6d34bd2505a1ff7a47e738b1f0a476f7146b329f5"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
