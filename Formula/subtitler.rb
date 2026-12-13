class Subtitler < Formula
  desc "Subtitles for any video, in any language"
  homepage "https://github.com/dsretenovic/subtitler"
  version "1.1.1"
  license "MIT"

  on_macos do
    depends_on "ffmpeg"
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/subtitler/releases/download/v1.1.1/subtitler-macos-arm64.zip"
      sha256 "c2a540d498d859fd126413ef729f1f932fd53e5490161e741780d2a2553ad1ba"
    else
      url "https://github.com/dsretenovic/subtitler/releases/download/v1.1.1/subtitler-macos-x64.zip"
      sha256 "5fefd40c80376e068537b155a8343cab3403f7135aa08c5ee88cdafa115e37c5"
    end
  end

  on_linux do
    depends_on "ffmpeg"
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/subtitler/releases/download/v1.1.1/subtitler-linux-arm64.tar.gz"
      sha256 "8a9c8cf6b2045f636ab96016e2f83e5498f471c643e2f934af4e1cb493aa2055"
    else
      url "https://github.com/dsretenovic/subtitler/releases/download/v1.1.1/subtitler-linux-x64.tar.gz"
      sha256 "ad51f81175ae557d6b2fdf641f8cce68e3655005f977202c376e04583fb89a27"
    end
  end

  def install
    libexec.install "subtitler", "subtitler-runtime-1.1.1"
    bin.install_symlink libexec/"subtitler"
    doc.install "LICENSE", "README.md", "PYTHON-LICENSE.txt", "PYTHON-THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/subtitler --version")
  end
end
