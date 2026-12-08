class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.08-203239-511dbc3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-203239-511dbc3/nav-pilot-darwin-arm64"
      sha256 "8727ab08e708bad10038b0ede41f47f610fab65910a4c75b72f760584fe50d78"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-203239-511dbc3/nav-pilot-darwin-amd64"
      sha256 "95bd20f956c534c29b95b69f031c0eb0ab46d326edc8399af70d35ba5c918738"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-203239-511dbc3/nav-pilot-linux-arm64"
      sha256 "0f25a04fb85a3fabe39c8906a8dcb5f240bf4d8c0553b63762cabd34143bd7a1"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-203239-511dbc3/nav-pilot-linux-amd64"
      sha256 "9a0f1d0ff64949f032d285cf0560f2b79922bbf08211ca9dbafb348060f10620"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
