class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.05-135705-78d95b3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-135705-78d95b3/nav-pilot-darwin-arm64"
      sha256 "dd7369f818a62c6f19dc76e3e6520f38baafb1f082bb9331d7c55b122c35a59e"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-135705-78d95b3/nav-pilot-darwin-amd64"
      sha256 "047c91d9851f588217b919d064f0312dc35bca43dfbd94133db4de598b9d9c86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-135705-78d95b3/nav-pilot-linux-arm64"
      sha256 "df6cdacbcd434b520c0469f50dfdda53ac4c8d956009583d674e86c1d6567ff8"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-135705-78d95b3/nav-pilot-linux-amd64"
      sha256 "0e86588c32ad7aa6bc2e0dd144d097803e4f79c054f96b1f09229b0046ed8818"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
