class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.06-222452-8230c71"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-222452-8230c71/nav-pilot-darwin-arm64"
      sha256 "9221cab6fcb56b619293f4afca3beb3ab40685e4c00aae9cc910f28a39119787"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-222452-8230c71/nav-pilot-darwin-amd64"
      sha256 "ebacbfd0680a8bacbeea9d40037f1ca6a2caffa3738ffe3b9fb2ca98ede761e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-222452-8230c71/nav-pilot-linux-arm64"
      sha256 "9904be9730567c1f0d0de3750514a93d3149bc6828c3c187bc8ac1f0f2e8caf3"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.06-222452-8230c71/nav-pilot-linux-amd64"
      sha256 "1a58279e9281620b48e3aa56b7342b64aa31520fdadd5e29eb159450429dfae0"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
