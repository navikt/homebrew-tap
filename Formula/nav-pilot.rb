class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.09-195354-5f173bd"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-195354-5f173bd/nav-pilot-darwin-arm64"
      sha256 "14e485c8771e297286f020ab191462a79052060f9605c8f869a1558c96b8da49"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-195354-5f173bd/nav-pilot-darwin-amd64"
      sha256 "cf9d7b2d13722353ba8dfd09d63b696e8da2ddae12541692d01d7af5069bcfed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-195354-5f173bd/nav-pilot-linux-arm64"
      sha256 "2c22e65194a938f0b962b7caeb975d7b52b416e400fbe411d2a9a9291eb157aa"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-195354-5f173bd/nav-pilot-linux-amd64"
      sha256 "4f692993b7b625e561b8ce5b4d084fa27a54c58494d94e47a62f7932a1f6c228"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
