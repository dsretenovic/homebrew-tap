class Brainfuck < Formula
  desc "Brainfuck interpreter written in Rust"
  homepage "https://github.com/dsretenovic/brainfuck"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.1.0/brainfuck-macos-arm64.zip"
      sha256 "e5cb5040eb5c04a791113de225827cf995bd9515951224f7708d0155f4d7e887"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.1.0/brainfuck-macos-x64.zip"
      sha256 "c95371eb091733ead2e01246f5234fb9f9eae813d399c7ba441901532c7f41f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.1.0/brainfuck-linux-arm64.tar.gz"
      sha256 "2490ca52160b31535239a5dbee2f701df0e1fa0a41d25e634695c771c4d82844"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.1.0/brainfuck-linux-x64.tar.gz"
      sha256 "ab7807369b53a891c628574aa331ba0b6240cddb0aa11686abfd649f9b4cdb6d"
    end
  end

  def install
    bin.install "bfi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfi --version")
  end
end
