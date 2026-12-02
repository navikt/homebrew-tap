class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-111622-b814038"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-111622-b814038/nav-pilot-darwin-arm64"
      sha256 "1a332927c21fcda019d44669dfe9a7973c6bc5733b3def80f13434c839af38b3"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-111622-b814038/nav-pilot-darwin-amd64"
      sha256 "5fc59512ddac257cf5e471b95cfa97db53d3dc12fe13c864b358b8c1493504b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-111622-b814038/nav-pilot-linux-arm64"
      sha256 "08ad6ad3f88c9040c4a7afd81feb8e0f11258cce071a2df97b5cb0ff5ab3c890"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-111622-b814038/nav-pilot-linux-amd64"
      sha256 "243df524b2aff0c7408bb9bf2fe4c14bf0131cd3a840334180c6665419ce2e75"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
