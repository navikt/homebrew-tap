class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.28-225452-d316463"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-225452-d316463/nav-pilot-darwin-arm64"
      sha256 "1bfc5a40318fa3c595a5ac99986ae84396d00a9429c4eb1ebe8bd137f36a1789"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-225452-d316463/nav-pilot-darwin-amd64"
      sha256 "0c8cb983b0ba98e0cae3caddf4874585518395840bdac5c9472a8296783cf4df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-225452-d316463/nav-pilot-linux-arm64"
      sha256 "3328d94c48f6715f5fc7a985ac4dbab376afd7b71d7a318c03321d6086a433d4"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.28-225452-d316463/nav-pilot-linux-amd64"
      sha256 "050e3a3439b5dbe5ec6fc5664220e956c927d2d2db350cdad0ba36befd1e1cb5"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
