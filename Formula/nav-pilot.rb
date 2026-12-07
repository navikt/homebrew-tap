class NavPilot < Formula
  desc "Nav's institutional AI developer toolkit for GitHub Copilot"
  homepage "https://github.com/navikt/copilot"
  version "2026.12.07-182646-d74f144"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-182646-d74f144/nav-pilot-darwin-arm64"
      sha256 "8ecf6d588da96395c7f09c431e3f470109f15bc555899592607a41051bf9bacc"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-182646-d74f144/nav-pilot-darwin-amd64"
      sha256 "379c16c05ed4f463b74b3ef0b6155a3dfadea0af08af6bf4b7f5b51d6930d5eb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-182646-d74f144/nav-pilot-linux-arm64"
      sha256 "153470d67a3c7bdb8f8a3c87081acf1a3d8ad4aacefe784a1d9b3df36af45c82"
    else
      url "https://github.com/navikt/copilot/releases/download/nav-pilot/2026.12.07-182646-d74f144/nav-pilot-linux-amd64"
      sha256 "773029c98addbc88dc1679e87d3a98563f746cce632cd5ad1b1c1fb77d425bc6"
    end
  end

  def install
    bin.install Dir["nav-pilot*"].first => "nav-pilot"
  end

  test do
    assert_match "nav-pilot", shell_output("#{bin}/nav-pilot version")
  end
end
