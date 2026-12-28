class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-083136-af4f031"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-083136-af4f031/nav-pilot-darwin-arm64"
      sha256 "b0c0ae06fe582fa14857be1e9a60203a36f0145b0523e1031f6e932db058c778"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-083136-af4f031/nav-pilot-darwin-amd64"
      sha256 "c31a1c0a922b7b651166218228075bbc8a65e3eb937a1017b04fd12e05fb170b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-083136-af4f031/nav-pilot-linux-arm64"
      sha256 "838fcccc55444e5e295397e93f206ffb333af1c3b2e40b2b89097de03cdb0485"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-083136-af4f031/nav-pilot-linux-amd64"
      sha256 "42196044c437c5799d709d9c8d28fa3857316488140e1fa7e0ac9e78c956bfe6"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
