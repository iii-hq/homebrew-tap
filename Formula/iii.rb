class Iii < Formula
  desc "WebSocket-based process communication engine"
  homepage "https://github.com/iii-hq/iii"
  version "0.28.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.28.0/iii-aarch64-apple-darwin.tar.gz"
      sha256 "3807152b41d8930d78521b99c6889883fe99ef07e4aaa6388a14751da57f3fbf"
    else
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.28.0/iii-x86_64-apple-darwin.tar.gz"
      sha256 "205add6ab32ea506db11cf329a8734cfbe1beda113fec0313ddb171d6fc1d35a"
    end
  end

  def install
    bin.install "iii"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/iii --version")
  end
end
