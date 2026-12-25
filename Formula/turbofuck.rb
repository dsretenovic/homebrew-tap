class Turbofuck < Formula
  desc "Fastest Brainfuck interpreter, written in Rust"
  homepage "https://github.com/dsretenovic/turbofuck"
  version "2.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/turbofuck/releases/download/v2.0.0/turbofuck-macos-arm64.zip"
      sha256 "1bb28991fe20c684ce91dd6801c8040cf9f8de01634f8d87541ba8a31330b541"
    else
      url "https://github.com/dsretenovic/turbofuck/releases/download/v2.0.0/turbofuck-macos-x64.zip"
      sha256 "e24c4704460cb8bbce49dee18892cd092bbbb5d34200acd7079e3ccc1236270a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/turbofuck/releases/download/v2.0.0/turbofuck-linux-arm64.tar.gz"
      sha256 "a175962736d3effbf758a17df267f8358b2253f46097a9fc7d75899546eb6c64"
    else
      url "https://github.com/dsretenovic/turbofuck/releases/download/v2.0.0/turbofuck-linux-x64.tar.gz"
      sha256 "c3345f367d033eaa2c2e7a6986917d13020db264d6c9af14a39f969a274bd7b9"
    end
  end

  def install
    bin.install "turbofuck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/turbofuck --version")
  end
end
