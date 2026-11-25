class Iii < Formula
  desc "WebSocket-based process communication engine"
  homepage "https://github.com/iii-hq/iii"
  version "0.27.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.27.0/iii-aarch64-apple-darwin.tar.gz"
      sha256 "9aeea6578f11e4ea9a9f895520334e2905c5b1b3ac5d002ce87354c8874c37df"
    else
      url "https://github.com/iii-hq/iii/releases/download/iii/v0.27.0/iii-x86_64-apple-darwin.tar.gz"
      sha256 "2a3acfe53228e68b10b9a53570168735be03785c42fdac4f3e97958cc5b9830f"
    end
  end

  def install
    bin.install "iii"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/iii --version")
  end
end
