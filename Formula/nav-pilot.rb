class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.09-132951-ee5f8b2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-132951-ee5f8b2/nav-pilot-darwin-arm64"
      sha256 "55e9bd54495e1e246f3dc7d5099ef6fadb7ed4dfbfd72c7b1d0f629acbff9306"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-132951-ee5f8b2/nav-pilot-darwin-amd64"
      sha256 "b875de1bad810ee844ff25a99503941f71dec8e8f9c6e31007b8c2a7311a26c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-132951-ee5f8b2/nav-pilot-linux-arm64"
      sha256 "05c259365d1bec50a78352465ef2c29c33339405559bd66a6fa166781c05fa07"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-132951-ee5f8b2/nav-pilot-linux-amd64"
      sha256 "19bb32d7c01b3e68e718257ee821981a7b62e7acb9dfa1b398926696d425e433"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
