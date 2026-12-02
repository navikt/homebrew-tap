class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-190437-82e68db"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-190437-82e68db/nav-pilot-darwin-arm64"
      sha256 "ec750437052ac0ea8644848b3de34e51e3670c916a2fffb4c6c79105cb3c49de"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-190437-82e68db/nav-pilot-darwin-amd64"
      sha256 "9d079673d1578326ea06b393dd29939cbc711c36c3b176ffc5a4623332f80ff1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-190437-82e68db/nav-pilot-linux-arm64"
      sha256 "fddf4157c014dd55c1496cfaf970ab716a41a822eaeae2a0ea641b287b4e55a3"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-190437-82e68db/nav-pilot-linux-amd64"
      sha256 "2d86fdbb74e6ae6f7361abb9376815fa070e947f2a338a035536cd4bf6181730"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
