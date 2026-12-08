class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.08-135146-658e39d"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-135146-658e39d/nav-pilot-darwin-arm64"
      sha256 "afab2384a31cc7903e3385080e03a0cd988992b916a1e0090619fb73422b3135"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-135146-658e39d/nav-pilot-darwin-amd64"
      sha256 "0c9f802cc73bdd46ab42c82e3697d8b725e7bc44b2c7a83a415acae184edc508"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-135146-658e39d/nav-pilot-linux-arm64"
      sha256 "c4c2ea08ea4bee4a4cf0a73564aa3f31152ccc947c2b63cf46870c00750276e9"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-135146-658e39d/nav-pilot-linux-amd64"
      sha256 "630da7b1e8fd86c7794ffa97deaf6415883a51b0e5006d78b4a9a9652e86b506"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
