class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-153309-fa9df74"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-153309-fa9df74/nav-pilot-darwin-arm64"
      sha256 "d5284ac740c8f5c1d6de6e2015142f6749cfb4424f4ebde291235488f52a7775"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-153309-fa9df74/nav-pilot-darwin-amd64"
      sha256 "d977b4368ed72118acb9dbaf58183d341c7fc5e2bebe233b8e0db7cb0cbe95d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-153309-fa9df74/nav-pilot-linux-arm64"
      sha256 "da8d2e3d730d6e30a67022024e355f6d355cf1cf75e1393868700d57cbe25219"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-153309-fa9df74/nav-pilot-linux-amd64"
      sha256 "009b65c912817a772c9a0cc36cee775de422f041a26d0d50c1206f3b0dd6c5f4"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
