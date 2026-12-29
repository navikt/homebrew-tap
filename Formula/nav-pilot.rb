class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.29-175534-aaec2a4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-175534-aaec2a4/nav-pilot-darwin-arm64"
      sha256 "1f4b22a6bf01d37f955f48b42ba7fd77e517eba05a7c0b6e1bbdc9026ec7c9a3"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-175534-aaec2a4/nav-pilot-darwin-amd64"
      sha256 "f1e6ea82a6647071b7c6c39d4da9eff727f2c797b8945f9cb989a18c3d98eb0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-175534-aaec2a4/nav-pilot-linux-arm64"
      sha256 "7d63414b55f3809689cac20b27acebe522751949d2bef373d20e6928f865a393"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-175534-aaec2a4/nav-pilot-linux-amd64"
      sha256 "9b912bda6f3fb503b85381c234149482d455d0c9d31e0e2f3c642f49f222ca85"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
