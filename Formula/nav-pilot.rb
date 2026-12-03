class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-182321-fd7eaea"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-182321-fd7eaea/nav-pilot-darwin-arm64"
      sha256 "316f2bf1d33bc688b40d98b79e50651e75876215c2c138dc8de58a5ad7b1a917"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-182321-fd7eaea/nav-pilot-darwin-amd64"
      sha256 "65102b331e29098a26bff607ecc8e7b01d1681cc391693b533c6384d12217c43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-182321-fd7eaea/nav-pilot-linux-arm64"
      sha256 "45e7f9e6148625ee5ea8822d1c028c78cce510d484ee91b669d298920626c5a7"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-182321-fd7eaea/nav-pilot-linux-amd64"
      sha256 "87256b8018fe978f40f0a09c25cd08e225938e6d8d60a90900b364431b5954c6"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
