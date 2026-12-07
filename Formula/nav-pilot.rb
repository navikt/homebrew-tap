class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.07-102229-bbe707e"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-102229-bbe707e/nav-pilot-darwin-arm64"
      sha256 "ac8aa513c37935c8146a86297c5403e029baa28e7ea398cb650e527e051e495c"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-102229-bbe707e/nav-pilot-darwin-amd64"
      sha256 "17c8c8a63739e5f0df96d9c93e0d353e678a08d0078a45d044a2496c4563540e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-102229-bbe707e/nav-pilot-linux-arm64"
      sha256 "1a3d06fa74432ac7885fd14068bad69f6026ba86ff0eae414cada6f33a33a4cf"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-102229-bbe707e/nav-pilot-linux-amd64"
      sha256 "7c190d12108c332b2308f8c537702ae8d3a4069b442e8f2fe2cbe39dd97ad1b8"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
