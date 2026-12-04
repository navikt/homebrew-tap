class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.04-190126-9e9543b"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-190126-9e9543b/nav-pilot-darwin-arm64"
      sha256 "209567fab99fd35bab68f158e6fbb12c5b1ce60be810be12cf7d095437903234"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-190126-9e9543b/nav-pilot-darwin-amd64"
      sha256 "64e567bfe0c2f5d8c82fe4e3f944a93de14b29c772ab34d2c3f8df30a664fd9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-190126-9e9543b/nav-pilot-linux-arm64"
      sha256 "3faf626be1b3befdea12a01f9aa4a4ed8f3ce25a1eab4cd87d556f8791a4351c"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.04-190126-9e9543b/nav-pilot-linux-amd64"
      sha256 "3ac6b8f3f8e920e0568b330d90313c2b44707d89dd288268ebe090168d34026c"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
