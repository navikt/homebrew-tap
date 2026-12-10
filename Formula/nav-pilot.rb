class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.10-183808-0a27824"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-183808-0a27824/nav-pilot-darwin-arm64"
      sha256 "a23d29a2bfdc8704fc9f42f0590fac5d5fe792e029a5022d1d8d644db1d167d2"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-183808-0a27824/nav-pilot-darwin-amd64"
      sha256 "aeab20dca927297859b0d74e043e14f37fee87c7b12444ad62354f9b609cf48f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-183808-0a27824/nav-pilot-linux-arm64"
      sha256 "cdd5c34f46130aa65c7614574730df516837e5dacafef5fc9a460a4ca881a061"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-183808-0a27824/nav-pilot-linux-amd64"
      sha256 "fdf792714740c2f44847d152f4516bac0363892fbaa651cecccb576cb821b12f"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
