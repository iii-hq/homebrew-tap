class Iii < Formula
  desc "WebSocket-based process communication engine"
  homepage "https://github.com/iii-hq/iii"
  version "0.28.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.28.2/iii-aarch64-apple-darwin.tar.gz"
      sha256 "bdb0f3b071e6de0951d0b1579019b8d29c84bc16dd3619b021a46edcfd54947f"
    else
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.28.2/iii-x86_64-apple-darwin.tar.gz"
      sha256 "eeae773e1a02a9dac269a93daf97706d9fac1fe3dbc4027f17f53486abf5a7c3"
    end
  end

  def install
    bin.install "iii"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/iii --version")
  end
end
