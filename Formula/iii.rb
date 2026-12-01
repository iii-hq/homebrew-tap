class Iii < Formula
  desc "WebSocket-based process communication engine"
  homepage "https://github.com/iii-hq/iii"
  version "0.27.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.27.1/iii-aarch64-apple-darwin.tar.gz"
      sha256 "9c8f38824cb8db5c63ff2db1b26fdff2435c4ac96121958ad1f8894b16de5613"
    else
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.27.1/iii-x86_64-apple-darwin.tar.gz"
      sha256 "fe15b5510fcbd0611799c9b727afd95d93c5e21b859b35d52bcb07db7d6bee36"
    end
  end

  def install
    bin.install "iii"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/iii --version")
  end
end
