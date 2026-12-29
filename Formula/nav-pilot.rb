class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.29-170356-4c2edf5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-170356-4c2edf5/nav-pilot-darwin-arm64"
      sha256 "791a269a03970f37a4dd898a5647c6ae184a05e5f8ab930c5a17e8d4a44a42df"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-170356-4c2edf5/nav-pilot-darwin-amd64"
      sha256 "8754ee66368361c77f2c55c56f5e919290f353ec0437b4119f919d7851b9a25b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-170356-4c2edf5/nav-pilot-linux-arm64"
      sha256 "8c26794c783d2563240d63cd6767fa864a55dfa57365b35e3ce322ce3185cf95"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.29-170356-4c2edf5/nav-pilot-linux-amd64"
      sha256 "18cf726e9d6d0ee5ded6c13265764891771045729d095f6cea7d537f74193f6c"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
