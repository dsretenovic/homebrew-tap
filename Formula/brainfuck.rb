class Brainfuck < Formula
  desc "Brainfuck interpreter written in Rust"
  homepage "https://github.com/dsretenovic/brainfuck"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.1/brainfuck-macos-arm64.zip"
      sha256 "662ed3685a7af8d944d7c7a010888547639f9c747447a52a544f19eb77de8d41"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.1/brainfuck-macos-x64.zip"
      sha256 "b500a3640ba90825d8648c09b5ea9a54c136dc0b5607e126bb348c9452989637"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.1/brainfuck-linux-arm64.tar.gz"
      sha256 "0232aff1030293a94f3a0140c0f0b5ac58664f5e9b280a7d84efef5fbfac2c1f"
    else
      url "https://github.com/dsretenovic/brainfuck/releases/download/v1.0.1/brainfuck-linux-x64.tar.gz"
      sha256 "9eef608e569d7264f1f4a08ba094e4238212b2ecb755a622c261195cc2a9a883"
    end
  end

  def install
    bin.install "bfi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfi --version")
  end
end
