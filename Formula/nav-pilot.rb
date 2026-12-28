class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-123820-18048a6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-123820-18048a6/nav-pilot-darwin-arm64"
      sha256 "eafddfd10e32e758aaf7e715ccb6373d3cd1f36b44710d5ee42381f01ab005a9"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-123820-18048a6/nav-pilot-darwin-amd64"
      sha256 "e807dd6e9a37bc61bb5c518fe7e7d16ae8d8a024cf8195ab2647f1e745ecc90f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-123820-18048a6/nav-pilot-linux-arm64"
      sha256 "12edce0f5ab4ab7a8bf90e2e793dac2661ed6f22060ce3f41bb651a646766d33"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-123820-18048a6/nav-pilot-linux-amd64"
      sha256 "478e45235c24a0dba0c91f6d1a50412ed6e69098e49b2d34a74a3ed6610c4880"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
