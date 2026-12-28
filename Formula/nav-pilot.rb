class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-074703-9c8b83a"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-074703-9c8b83a/nav-pilot-darwin-arm64"
      sha256 "6c4b55d320a0a84f1bff517c80af84653e1dc1292cf9a4b5817ec3829e3d2164"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-074703-9c8b83a/nav-pilot-darwin-amd64"
      sha256 "fa76b3de1282bc165f605e05429f27e9ce175115093467a570ca7bc69d675be6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-074703-9c8b83a/nav-pilot-linux-arm64"
      sha256 "d0da770474b2230c38345665e2e73810a3b275d9e044ed5c3649e54a1f07f20a"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-074703-9c8b83a/nav-pilot-linux-amd64"
      sha256 "207e17ea0b5e96479df2061ace9462b80c9669cc924c601c027fa5881532628e"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
