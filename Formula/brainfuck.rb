class Brainfuck < Formula
  desc "Fastest Brainfuck interpreter, written in Rust"
  homepage "https://github.com/dsretenovic/brainfuck"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.2.0/brainfuck-macos-arm64.zip"
      sha256 "c6edcb49b336e9099029071a953844268c6df549bd36b18590c9d3bc86ac6078"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.2.0/brainfuck-macos-x64.zip"
      sha256 "ab177ae9e6981faf773c2dd30fdd5799648728801034be1d520abbade8b0d28c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.2.0/brainfuck-linux-arm64.tar.gz"
      sha256 "b0848898df53c0156a2ae3d460c81c38e3b8b9cd4806e6f0c8f9bd47adeb2387"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.2.0/brainfuck-linux-x64.tar.gz"
      sha256 "2fe3c3acce4eb510594624fabe18a7f644e38a59355fa76d3ec86400adc17aa1"
    end
  end

  def install
    bin.install "bfi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfi --version")
  end
end
