class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.14-110923-4ab6e7a"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.14-110923-4ab6e7a/nav-pilot-darwin-arm64"
      sha256 "d6e4fda0f1e6e2aed5b7ce2b8433ef46ae6cb3918d2aa331fd860c58fa89d43d"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.14-110923-4ab6e7a/nav-pilot-darwin-amd64"
      sha256 "1ff5975107dd9c91aa9c0d504d2d569e584c675de1e8ab5cbecfd09bcc0ba5b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.14-110923-4ab6e7a/nav-pilot-linux-arm64"
      sha256 "54a9ce8b7a2cd8ebc35af14197f25a812ddadaf49e5f6948bc168160ecb22867"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.14-110923-4ab6e7a/nav-pilot-linux-amd64"
      sha256 "9303b066db852c32d7df45015d13a79494aa69e92af0bee8ea302d1b3452491f"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
