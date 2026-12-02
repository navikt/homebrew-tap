class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.02-115818-b81d256"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-115818-b81d256/nav-pilot-darwin-arm64"
      sha256 "476fffb1cd321edb8ca702ad6ddc681b7f867ec4c351ffbf31bbdbe331664940"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-115818-b81d256/nav-pilot-darwin-amd64"
      sha256 "10e27cded92589b474706f71405cf808c16136d7db376155b904ebf36b0418d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-115818-b81d256/nav-pilot-linux-arm64"
      sha256 "b6f90897b6227acddf1f769bbee32cf369322705f77c4741da15504f8641ac69"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.02-115818-b81d256/nav-pilot-linux-amd64"
      sha256 "1947f03f07e3ea65628d4859ae685368f09b6d633c4493de657f0edd615e3534"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
