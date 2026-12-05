class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.05-180228-8bd6bcc"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-180228-8bd6bcc/nav-pilot-darwin-arm64"
      sha256 "6dc74c34dd0a55dbb478f9ebba21bb1b577fe2994f0dc69dc35b170fe97bf811"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-180228-8bd6bcc/nav-pilot-darwin-amd64"
      sha256 "b21f3274ae7713b00c405d6d6a0cfd7d715d884191492664f7ce3bfe2eb1fc09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-180228-8bd6bcc/nav-pilot-linux-arm64"
      sha256 "7d82b97c8e2ebbe9da5abaabd478b59ac8fa78e94da2c578a3e61cbcc29a443d"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.05-180228-8bd6bcc/nav-pilot-linux-amd64"
      sha256 "d577ec52973fa4998632878ea5a09eb85c04f20e2ba65176881b3bc235c09641"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
