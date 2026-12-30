class Cplt < Formula
  desc "Kernel-enforced sandbox wrapper for coding agents"
  homepage "https://github.com/navikt/cplt"
  version "2026.12.30-120458-bd59df7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-120458-bd59df7/cplt-aarch64-apple-darwin.tar.gz"
      sha256 "fa3ba64f25c37b43f1cad9d171952978388a7e252b7be2fe83885bf611bb3f78"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-120458-bd59df7/cplt-x86_64-apple-darwin.tar.gz"
      sha256 "75156bae80731f07dd33d2a7601fc15867350a824fe0abb3b350f93b0d3de88e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-120458-bd59df7/cplt-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8eb3f49198f177b8657616e62a725ebdba3bf31dec0ccd6164358ae9ce8e92ab"
    else
      url "https://github.com/navikt/cplt/releases/download/2026.12.30-120458-bd59df7/cplt-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "483bb4befff70b2f7665576bc7c41b062a1eae91fc10e89968f1573b9e928984"
    end
  end

  def install
    bin.install "cplt"
  end

  def caveats
    <<~EOS
      No cplt config yet? Run this to get the recommended defaults:
        cplt config init
    EOS
  end

  test do
    assert_match "cplt", shell_output("#{bin}/cplt --version")
  end
end
