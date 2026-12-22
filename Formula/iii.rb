class Iii < Formula
  desc "WebSocket-based process communication engine"
  homepage "https://github.com/iii-hq/iii"
  version "0.28.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.28.1/iii-aarch64-apple-darwin.tar.gz"
      sha256 "0ae3545e9ba62f27ba17140e80a0fcbc9b487250ab4adeb812201838982e0edb"
    else
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.28.1/iii-x86_64-apple-darwin.tar.gz"
      sha256 "b8cb4a5336af0f4141a631e3593640911695959d8d2f0220569cea5e52b1aac4"
    end
  end

  def install
    bin.install "iii"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/iii --version")
  end
end
