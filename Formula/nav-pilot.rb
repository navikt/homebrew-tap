class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-143321-10cb408"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-143321-10cb408/nav-pilot-darwin-arm64"
      sha256 "5d86194e523be3f846b50d36458d37dc718fcb19ea0f2d04e543cf5ed2bae98b"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-143321-10cb408/nav-pilot-darwin-amd64"
      sha256 "5c619b3ca0867b13595936bd1f9833256104ca4741408f39c403eb78a3bda6f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-143321-10cb408/nav-pilot-linux-arm64"
      sha256 "1362f86a381514d437acf1d27e8937f802f1230d1907abab996a18e85c925cde"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-143321-10cb408/nav-pilot-linux-amd64"
      sha256 "d9527f8ec4d8412e2fbad6f3f077569dd2dcfd856f109edf4518d9eb02d5531b"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
