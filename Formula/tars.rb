class Tars < Formula
  desc "Local-first automation runtime written in Go"
  homepage "https://github.com/devlikebear/tars"
  version "0.76.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devlikebear/tars/releases/download/v0.76.0/tars_0.76.0_darwin_arm64.tar.gz"
      sha256 "d9b918fa251d43e52a9ec4421f92b3789804571f3579b3f9bbc879083eabe390"
    else
      url "https://github.com/devlikebear/tars/releases/download/v0.76.0/tars_0.76.0_darwin_amd64.tar.gz"
      sha256 "36b46b951647785dc22abc3bd8a01aaf71fbb64f4823695822990a713dfa1e0d"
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
