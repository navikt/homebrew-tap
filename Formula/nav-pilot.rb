class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-005402-ffea3d6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-005402-ffea3d6/nav-pilot-darwin-arm64"
      sha256 "0d7c2ea5612615c12d821811a8e809a14c41e8a52707c9e1176329d624f68e9a"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-005402-ffea3d6/nav-pilot-darwin-amd64"
      sha256 "723d9b0c177cc8299738cbc4ae0bb17ab5484d993500ee1174c15f25b2d789c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-005402-ffea3d6/nav-pilot-linux-arm64"
      sha256 "a103384588891edf896a369459956054d1c5d683ef95aede8cb7776e3f7d0363"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-005402-ffea3d6/nav-pilot-linux-amd64"
      sha256 "ff93ef88039a11472534c8d973f5c172254e610eafe0f04c6d08911a1d92292e"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
