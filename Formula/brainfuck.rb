class Brainfuck < Formula
  desc "Brainfuck interpreter written in Rust"
  homepage "https://github.com/dsretenovic/brainfuck"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.0/brainfuck-macos-arm64.zip"
      sha256 "414a2fb3ee0829a765fff9a9692bde3ca61d84ae6519579b751fa0656c7164bb"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.0/brainfuck-macos-x64.zip"
      sha256 "81cc0846f592dbcc4a5499adfeaa8de7a13853202437ad42c73688a493c8ca3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.0/brainfuck-linux-arm64.tar.gz"
      sha256 "ddabf6379483a77d419f7a6386fef04493cea654b6a444f03c461ce198466939"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.0/brainfuck-linux-x64.tar.gz"
      sha256 "b526f61d94f98d4948dc9170ea9b71e6f0e93c401418234d7a78c703daa51bc7"
    end
  end

  def install
    bin.install "bfi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfi --version")
  end
end
