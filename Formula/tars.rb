class Tars < Formula
  desc "Local-first automation runtime written in Go"
  homepage "https://github.com/devlikebear/tars"
  version "0.77.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devlikebear/tars/releases/download/v0.77.0/tars_0.77.0_darwin_arm64.tar.gz"
      sha256 "b31997b281c7e48347f18db67745d06103eba720d51e4068adf211f95d8d2aa8"
    else
      url "https://github.com/devlikebear/tars/releases/download/v0.77.0/tars_0.77.0_darwin_amd64.tar.gz"
      sha256 "f6205cb658db65ccab814cf37fea013ad925be5457be287a9dce5259a9e62ef5"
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
