class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.10-142036-4fe84bd"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-142036-4fe84bd/nav-pilot-darwin-arm64"
      sha256 "0b02eaebb42b86c5f2c1296594d363b71ce3e444e3627237b949524567314970"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-142036-4fe84bd/nav-pilot-darwin-amd64"
      sha256 "d7da9b2334156eefc782d2f50ff40de1eaf6c46f0d90bae69de6f7563ded73f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-142036-4fe84bd/nav-pilot-linux-arm64"
      sha256 "09bf3dbb3b82f48b5229daf17e190848349e6dfe5cf1ab30aab0d334c714f728"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-142036-4fe84bd/nav-pilot-linux-amd64"
      sha256 "6e626f214dc90939c895151f14f4fd89cac4740159bce06d7e09bcd78352a05e"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
