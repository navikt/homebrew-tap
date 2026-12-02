class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-151757-f7cf501"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-151757-f7cf501/nav-pilot-darwin-arm64"
      sha256 "ea6c235f3d2e9880163f3084c5bbaaae20ab379fb2797d052f2befd19c931985"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-151757-f7cf501/nav-pilot-darwin-amd64"
      sha256 "5945edeedd38153d762641d1c01e4c8015714ba95a53993f32f58e2a97f58ee6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-151757-f7cf501/nav-pilot-linux-arm64"
      sha256 "e87dc5bd231783f6b4bb7e6ca048a0cd5f9facf1275c5a6c50a84a33d9b25486"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-151757-f7cf501/nav-pilot-linux-amd64"
      sha256 "5dab2855eb8b0d60cbbd038fa6b52597b6a35e29f4cbab89d16fe5d79b7083d7"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
