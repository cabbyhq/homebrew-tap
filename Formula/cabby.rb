class Cabby < Formula
  desc "Real-time WebSocket server compatible with AnyCable clients"
  homepage "https://cabbyhq.com/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.9.0/cabby-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "b2a8d806d671a57bb0aaede91ac343545bd6904a7e5a23f1e13ee030af6a6377"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.9.0/cabby-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "e37ce2fc964cca54ccab55f2b6e44a2ca432f2eae77f841df3c00243c74b0ccb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.9.0/cabby-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ef909a9b30c9c06166c64d998b025be33d0edf64af39f2eee23c024f138e42c"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v0.9.0/cabby-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b781220debfd570e434860c37baf34518e3d4096d7848b955c89ecd31f3f5177"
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
