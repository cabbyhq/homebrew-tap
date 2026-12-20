class Cabby < Formula
  desc "Real-time WebSocket server compatible with AnyCable clients"
  homepage "https://cabbyhq.com/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.1.0/cabby-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6ff20e8e307ecb5538dff959dc1864614cfabf9289e8622a3c16eff170e90690"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.1.0/cabby-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "7c9fec56b071f11ac4e9b453810d9ef33c1bb332e6e1c96e0ec7e51dc897609d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.1.0/cabby-1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1bc7d78b10e7bd11cb1e5074145044cd4dc3973d0eb38e5f1c41c7226737a61"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.1.0/cabby-1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58c66a57019975845fd931490a3651d3ace5956fc372b28d06bf0f692c23322c"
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
