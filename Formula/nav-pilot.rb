class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.03-202242-c6f459b"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-202242-c6f459b/nav-pilot-darwin-arm64"
      sha256 "25bca3e4d05de40b8e24c0a0113a7f3192f7c7f0da53a6147cca7c96003ed489"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-202242-c6f459b/nav-pilot-darwin-amd64"
      sha256 "f2d024070dfbe7a866bddda0ffcfcfadda9d7957b571d3082776de3065427266"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-202242-c6f459b/nav-pilot-linux-arm64"
      sha256 "f0068882e54741c793fa148b37cc794acaa91e31c4307ab9861990c9abe124ba"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.03-202242-c6f459b/nav-pilot-linux-amd64"
      sha256 "cec659771f49d8a01af5991636821805e0b4478ac60055213e7e5236790ea4d8"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
