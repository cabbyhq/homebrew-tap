class Cabby < Formula
  desc "Real-time WebSocket server compatible with AnyCable clients"
  homepage "https://cabbyhq.com/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.10.0/cabby-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "af587ad57c35071e1839e980ec26f1a8dcb81faa0350f97fe8bc77ef709a9510"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.10.0/cabby-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "0f1499e4cd0e4042d140f4d6f4c0bb8c76978711fd573903b32ee5023b20212a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.10.0/cabby-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edc12fffcdecb4020285bdc1c87ddf0edf6156f1773afeacc42a33e898016853"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.10.0/cabby-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba95bb91583a0599662b5bc965a4b1bb48be1c3acacf6900155e8a2d07dc019c"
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
