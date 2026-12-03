class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-123858-cf648c2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-123858-cf648c2/nav-pilot-darwin-arm64"
      sha256 "47f65faebf9f8b1c4834e478ffc859ba7e593e347f6e13f7bf67e101fc51febb"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-123858-cf648c2/nav-pilot-darwin-amd64"
      sha256 "ea5fbbec9042932f125a011bb547ea42c8134c00ef0a559d375560cf4567d721"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-123858-cf648c2/nav-pilot-linux-arm64"
      sha256 "d27446cc19015421fe43fa95ef2e2b68f66232a00e0b0e3c289ce048c88bf039"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-123858-cf648c2/nav-pilot-linux-amd64"
      sha256 "fceecbaaf228cf66e3da41b2509cc5cb984cb4926f227f499ccbd1d4a7930421"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
