class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-080502-ce60472"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-080502-ce60472/nav-pilot-darwin-arm64"
      sha256 "33c9224851e82f87fadc55e8a8e4ecb6f9e6f47e13e3fe6ba3fb762445bb11cb"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-080502-ce60472/nav-pilot-darwin-amd64"
      sha256 "9977dbcd603fe0b470537c4d3030fc530f67c363483a03787d375683d55de184"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-080502-ce60472/nav-pilot-linux-arm64"
      sha256 "d29205967177af49b941fa5859e996098285da7005eebdcbdf79ed86dfd2f01c"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-080502-ce60472/nav-pilot-linux-amd64"
      sha256 "7648ed47323a53c46df0b7a4d874d9031c1bd130c2c76dd62029655bf15ae259"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
