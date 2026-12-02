class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-155759-56812b7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-155759-56812b7/nav-pilot-darwin-arm64"
      sha256 "a5d04ff4b79aa3e397803818e97737658d7984ca0b68c01bdee0a56299be3b65"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-155759-56812b7/nav-pilot-darwin-amd64"
      sha256 "efa2e5a7a5075aa173044e2481340d70fbaf0a9fd010423de7d6030c3cfb0091"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-155759-56812b7/nav-pilot-linux-arm64"
      sha256 "915e9f66116f5ee9f6e5c92de319fd1f9f5f2c2bf0ca0a5f4f9a8be598e44943"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-155759-56812b7/nav-pilot-linux-amd64"
      sha256 "d2b0b59c75336660ef7c38c16d676a729c7ad647c3b5027ef1c74e9ceea9936d"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
