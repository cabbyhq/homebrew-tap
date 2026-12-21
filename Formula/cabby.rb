class Cabby < Formula
  desc "Real-time WebSocket server compatible with AnyCable clients"
  homepage "https://cabbyhq.com/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.2.0/cabby-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ea91538ba07a2b16b74933c3ec5412318b0997538142471d474d0af7734e069"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.2.0/cabby-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "38817c51f8209430fbe730601296ded3509da397f700477b46a3dd45d2af4edb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.2.0/cabby-1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63fd5cf735e32a7e99ee8ef47d5337b0948c68448612b94e1dee2f001ac17a95"
    end
    on_intel do
      url "https://github.com/cabbyhq/cabby-releases/releases/download/v1.2.0/cabby-1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffeadd7cd59456a7ca1d8dc90edf964f6c69353d4a7a12bac106bb9874dce068"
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
