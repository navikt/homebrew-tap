class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.08-100531-7da2a49"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-100531-7da2a49/nav-pilot-darwin-arm64"
      sha256 "6cbde3910bd9a322282fb7eb23e1402c12856c17c48e44b993394e6bcba02070"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-100531-7da2a49/nav-pilot-darwin-amd64"
      sha256 "d066ba026bd41bfb37dc86871bd558f623824959fa0a14267e69b1179017247a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-100531-7da2a49/nav-pilot-linux-arm64"
      sha256 "64af1568a55d61b4aeb080158b56a12a2b77a57e00f232ab9b33e974eeb961c6"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.08-100531-7da2a49/nav-pilot-linux-amd64"
      sha256 "984d1c9ab6dc9307aa029a6b617bc7efbed66e59c64cf5f378067910ad68d81c"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
