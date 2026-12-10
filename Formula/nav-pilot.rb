class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.10-070845-480fa84"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-070845-480fa84/nav-pilot-darwin-arm64"
      sha256 "ddb82ebf7fb7fffc0f4743f26a0653ee229b0770579f5f3aed4795f30c468fd1"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-070845-480fa84/nav-pilot-darwin-amd64"
      sha256 "6b297460cbc7f95ebe0c84a9c37ba2a92e86058c6925307cf95bbd29c8733132"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-070845-480fa84/nav-pilot-linux-arm64"
      sha256 "8dcac67e759e342ee82a96dc4f731e1bf620a414e53491b15cb0378c3ca6b4fd"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.10-070845-480fa84/nav-pilot-linux-amd64"
      sha256 "68c48cf6930861ba7430d8c7f1ff67e5a9fe035035731265d7da8e108b57365d"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
