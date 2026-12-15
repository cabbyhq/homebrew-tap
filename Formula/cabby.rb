class Cabby < Formula
  desc "Real-time WebSocket server compatible with AnyCable clients"
  homepage "https://cabbyhq.com/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.8.0/cabby-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "bfc19bc7e89e59010b5a9c3813eee04c3b5c780942dab2d7273753b7554881ef"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.8.0/cabby-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "b3e11d8e6432f81a3714313ec66e29d00f91071b94d59ab2c1e7919d9d42cfad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.8.0/cabby-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6242cc37f71c279e722edf4a517453e09ec5a5cc2685862d46b2f9c330d2e6de"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.8.0/cabby-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36fca4fb84d5300796cec9f05fd8859b37d7d579cfda62520ad0a850801dbc24"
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
