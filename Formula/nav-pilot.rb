class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.07-004646-53a5159"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-004646-53a5159/nav-pilot-darwin-arm64"
      sha256 "4cdb551e46e90a71ae2c6ba8650a6486e5248417bf09375fc03b2f4b762beec4"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-004646-53a5159/nav-pilot-darwin-amd64"
      sha256 "55708bddb7a0c43fa2f789ab4861011ffaf2722f22d5c42981653271d765f384"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-004646-53a5159/nav-pilot-linux-arm64"
      sha256 "f13a66feb9a46bfd8e1f7c02118b1fd3f619f38d77d2c59b0a12a705f34da1c7"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-004646-53a5159/nav-pilot-linux-amd64"
      sha256 "49341284fccbff9c3d99a4655a32f84ef2039a13c259efa93a53e374a2e65d9f"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
