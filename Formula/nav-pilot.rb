class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-071737-d06d2fe"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-071737-d06d2fe/nav-pilot-darwin-arm64"
      sha256 "05f466492699f92670653b65c809cef2a617b373771af415ad16e19ed8ba956b"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-071737-d06d2fe/nav-pilot-darwin-amd64"
      sha256 "1de6f553b148fae20f01d27b37687af506314a3ca62558be26a361f8317e78c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-071737-d06d2fe/nav-pilot-linux-arm64"
      sha256 "05a939fe1e427085340437eed1748a950c12406f145c7681f3d5e4de1fa5ae4c"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-071737-d06d2fe/nav-pilot-linux-amd64"
      sha256 "d9cda25410f27ec5a496cd0cfd7e3c46ddccfbbbf5159bb6ef96a22b3791f05c"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
