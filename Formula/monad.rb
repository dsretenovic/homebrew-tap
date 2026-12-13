class Monad < Formula
  desc "Watches what your machine is playing and logs it as a timeline"
  homepage "https://github.com/dsretenovic/monad"
  version "2.2.5"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/monad/releases/download/v2.2.5/monad-macos-arm64.zip"
      sha256 "21588cc2c016b5fdf059694992089eff8e0b6410e8f75a40cb811886513e92e6"
    else
      url "https://github.com/dsretenovic/monad/releases/download/v2.2.5/monad-macos-x64.zip"
      sha256 "e74c8289fea52cabbe261f55e252c0becab2e1afb15670ca09a85689d7f2982a"
    end
  end

  on_linux do
    depends_on "pulseaudio"
    if Hardware::CPU.arm?
      url "https://github.com/dsretenovic/monad/releases/download/v2.2.5/monad-linux-arm64.tar.gz"
      sha256 "e5afb37975ff018dd646f24ef3690075e8ed24da566cc32659dab702f50e1073"
    else
      url "https://github.com/dsretenovic/monad/releases/download/v2.2.5/monad-linux-x64.tar.gz"
      sha256 "6aef471ef52734d2275bcaadb578772a20298bcbeb153cb059ce2d5ebae3ca10"
    end
  end

  def install
    odie "monad needs macOS 14.2 or newer" if OS.mac? && MacOS.version < "14.2"
    bin.install "monad"
    bin.install "monad-audiotap" if OS.mac?
    pkgshare.install "monad.example.json"
    doc.install "LICENSE", "README.md", "THIRD-PARTY-NOTICES.md", "DOTNET-LICENSE.txt", "DOTNET-THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/monad version")
  end
end
