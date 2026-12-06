class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.06-194338-5bf9f67"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-194338-5bf9f67/nav-pilot-darwin-arm64"
      sha256 "187c8d70559c830f98b21910e71ff3e3fc9c815a643a7088810ce734da8b881c"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-194338-5bf9f67/nav-pilot-darwin-amd64"
      sha256 "bc99e71f6d016f921bc42c6d5305b012f9706b8b9f4d89cc4e0b1602c2547d1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-194338-5bf9f67/nav-pilot-linux-arm64"
      sha256 "7f56e6d6d5a18ab28042b69845333eb5b28b6252558d40ddcfa8778daa8d0cba"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-194338-5bf9f67/nav-pilot-linux-amd64"
      sha256 "215f111aceae1335ce9fa7345fe12d315e5dfc8099c55282eec14ca6e7bad172"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
