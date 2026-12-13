class Tars < Formula
  desc "Local-first automation runtime written in Go"
  homepage "https://github.com/devlikebear/tars"
  version "0.78.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devlikebear/tars/releases/download/v0.78.0/tars_0.78.0_darwin_arm64.tar.gz"
      sha256 "7c8831ab0ec6e26a78479814ef51cb4bb3ce0d2abb5a81aa6f051d1b1d8f1a6d"
    else
      url "https://github.com/devlikebear/tars/releases/download/v0.78.0/tars_0.78.0_darwin_amd64.tar.gz"
      sha256 "95e46145f459c8eaea4e9a74c971c8cdd4104aa6a7290af819b52a505012730d"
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
