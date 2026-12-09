class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.09-133352-40d57e9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-133352-40d57e9/nav-pilot-darwin-arm64"
      sha256 "860b3cd2d527313b79df098db3a5f5af79ef8e55f09e3d923daa734dea572681"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-133352-40d57e9/nav-pilot-darwin-amd64"
      sha256 "e9c39848caf832159c093d84498ccaf059b4a17ad8cfa3a61f7c131980971f2d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-133352-40d57e9/nav-pilot-linux-arm64"
      sha256 "66f5cdfede9298862a423e9cebdc8f9f5551e3a910e6fe8d8949c1216833d185"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.09-133352-40d57e9/nav-pilot-linux-amd64"
      sha256 "68e3b3096a7ff76045a3dbf6360b132a507a6fe7090ec89716fd0a549ae0b8b9"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
