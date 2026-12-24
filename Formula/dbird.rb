class Dbird < Formula
  desc "Fully playable terminal recreation of the classic Flappy Bird game"
  homepage "https://github.com/dsretenovic/dbird"
  version "1.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.2/dbird-macos-arm64.zip"
      sha256 "4750a88614b90008aa2389f5911a796afe31db8bf15d4b79150ce164f2c0bd30"
    else
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.2/dbird-macos-x64.zip"
      sha256 "49eef3a170b6e620dca08cfbcd5d27f1458b06a6c5eef7f662437bda69f3d18a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.2/dbird-linux-arm64.tar.gz"
      sha256 "802a868339286ff27632f43e6bf17d07ec7b38a0f1faee0564d6477b69afd3e1"
    else
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.2/dbird-linux-x64.tar.gz"
      sha256 "292c46e15333660fb16147217206e0b7bd5541fb616124df1b0f16f6dcac57d3"
    end
  end

  def install
    bin.install "dbird"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbird --version")
  end
end
