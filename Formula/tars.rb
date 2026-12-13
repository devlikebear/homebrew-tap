class Tars < Formula
  desc "Local-first automation runtime written in Go"
  homepage "https://github.com/devlikebear/tars"
  version "0.77.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devlikebear/tars/releases/download/v0.77.1/tars_0.77.1_darwin_arm64.tar.gz"
      sha256 "9c0fbb693f26033c24a83ff1f6559e6cf4608ce72b262c0b3ce691d8a71b95c2"
    else
      url "https://github.com/devlikebear/tars/releases/download/v0.77.1/tars_0.77.1_darwin_amd64.tar.gz"
      sha256 "291e9d4d7d0bfe544bd5149a5ff5cfe51fc2d65f74a87d2fc86339cbca351518"
    end
  end

  def install
    bin.install "tars"
    prefix.install "share" if Dir.exist?("share")
  end

  def caveats
    <<~EOS
      Optional assistant dependencies are not installed by this formula.
      Install them separately when needed:
        brew install ffmpeg whisper-cpp

      This formula is the command-line install. The desktop app (tray,
      approval notifications, its own window) ships its own tars, so with
      it you do not need this formula:
        brew install --cask devlikebear/tap/tars-desktop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tars --version")
  end
end
