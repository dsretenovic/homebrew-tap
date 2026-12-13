class Dbird < Formula
  desc "Fully playable terminal recreation of the classic Flappy Bird game"
  homepage "https://github.com/dsretenovic/dbird"
  version "1.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.1/dbird-macos-arm64.zip"
      sha256 "a238b6cc23b6191767024f9c6564e7409ad5b4d53ccec9773e2ad78927357f20"
    else
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.1/dbird-macos-x64.zip"
      sha256 "21a13a42bc41853a7d4d50e6c5c85f683e25a88a7f674fe09bafc1c7eb6a7f71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.1/dbird-linux-arm64.tar.gz"
      sha256 "2837996abedd9cbe0807f80d48436af01db6400a10475c6634fdbee847a33a3e"
    else
      url "https://github.com/dsretenovic/dbird/releases/download/v1.5.1/dbird-linux-x64.tar.gz"
      sha256 "422152c1e08dbfea17d38b21b4d7330903d58e8bbb0c69689e8d47f3a8c550a4"
    end
  end

  def install
    bin.install "dbird"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbird --version")
  end
end
