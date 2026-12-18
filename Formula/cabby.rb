class Cabby < Formula
  desc "Real-time WebSocket server compatible with AnyCable clients"
  homepage "https://cabbyhq.com/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.0.0/cabby-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "d00e6a1e2132629f260288ac09312bfdb84782d9134255d666f377eb3d24a4a7"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.0.0/cabby-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe917eb70ee5d1640d86719b697383030cc9582659f7cb6e1b81dc68efe60839"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.0.0/cabby-1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecd22b1976f4e942898981aa0d83358964ca4e2412c4afc83b7d8f6a687d0ec4"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.0.0/cabby-1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "519888acaa9f853e54c399473376ceab36e34a216f1316a684acac18586ca826"
    end
  end

  def install
    bin.install "cabby"
    doc.install "LICENSE", "THIRD_PARTY_LICENSES.md"
  end

  test do
    assert_match "cabby #{version} ", shell_output("#{bin}/cabby --version")
  end
end
