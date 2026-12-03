class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-211811-4f9171c"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-211811-4f9171c/nav-pilot-darwin-arm64"
      sha256 "d42114cc01e7a71e0cc5861630d02ea7eaa8f2390ab023b1a4101fb631948aac"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-211811-4f9171c/nav-pilot-darwin-amd64"
      sha256 "35b2005b28a00436676a741187336b2adc448eceffac0e57496cab2d5a1ae630"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-211811-4f9171c/nav-pilot-linux-arm64"
      sha256 "af701c273352d0821dbc481f8aa497e8c2b0548cb5a4374ee9735c60515ab204"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-211811-4f9171c/nav-pilot-linux-amd64"
      sha256 "213b5c033866b0365437b8390a09b641e75fe0bb7d055ea75216f0565a84f06b"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
