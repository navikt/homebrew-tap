class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-130118-964d407"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-130118-964d407/nav-pilot-darwin-arm64"
      sha256 "a0d55773d4337897b015476e09e41628e263f6415c7ff00e0e9db6473a652e7a"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-130118-964d407/nav-pilot-darwin-amd64"
      sha256 "1fd85e8820241d46c00254ff1aff22892476684009d5b0535a8364fe34120edf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-130118-964d407/nav-pilot-linux-arm64"
      sha256 "559c4e1dab117e475062f2d5406400afca93c50627de20d6a8b8dedfed861b11"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-130118-964d407/nav-pilot-linux-amd64"
      sha256 "decb454edb65f7b2237b093329db85462a092e146cde1cdca9779e682cac9fdd"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
