class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-205221-c621f0a"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-205221-c621f0a/nav-pilot-darwin-arm64"
      sha256 "e611bcee7bacbbcdcba369bc20c815baa6c30a83f52860ef1d682267e660388d"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-205221-c621f0a/nav-pilot-darwin-amd64"
      sha256 "ec1938c24a756b6aeaa2424f9b85995c875b40e927b4f51f45f52bc95f15bdbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-205221-c621f0a/nav-pilot-linux-arm64"
      sha256 "409f5b4be3a1941e0be5dd6fd234ea6134fbf9a1d4bdf6deccb91814b74be368"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-205221-c621f0a/nav-pilot-linux-amd64"
      sha256 "8e003a2a1926c16079db06f63d81be322d4a9d144ecdb6b0dd7c00eba78f4253"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
