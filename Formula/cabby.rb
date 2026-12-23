class Cabby < Formula
  desc "Real-time WebSocket server compatible with AnyCable clients"
  homepage "https://cabbyhq.com/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.3.0/cabby-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d5c3046331e2df76817c04ec73859757f4d1bf69c6495ffda98c51e93d94c45a"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.3.0/cabby-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "59bf5d8a320990918657eee7ec5078a34469245d85e13ffbc10675265a6075c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.3.0/cabby-1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35c5e27943e8b91c326aee08cb34a0852054d86fadd543ffd3a1a8b83491f583"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.3.0/cabby-1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1af24a9c04a59e0a395e90049229d68ed1fd7246e71706e55e24d9a1a81f1c9"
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
