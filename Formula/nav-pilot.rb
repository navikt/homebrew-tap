class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.05-153244-0dacc54"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-153244-0dacc54/nav-pilot-darwin-arm64"
      sha256 "7f85b832e9ea6b8cd3f1ed7ae95983fbb68035f61c23e0e9683cc629d59b24e9"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-153244-0dacc54/nav-pilot-darwin-amd64"
      sha256 "2e3c8b1170099fad9f857285c5ab39691e652d5edd3349671486bc0c30eba2f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-153244-0dacc54/nav-pilot-linux-arm64"
      sha256 "f06c15694e7f55de005f37b49d7a357c94c7853c5c991ace993bfb79e7e5f1d0"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-153244-0dacc54/nav-pilot-linux-amd64"
      sha256 "115f4a3778f4dfe62ad6b9272f400429d5ae729a29ef53ff46e150150647a3ea"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
