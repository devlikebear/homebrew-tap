class Tars < Formula
  desc "Local-first automation runtime written in Go"
  homepage "https://github.com/devlikebear/tars"
  version "0.74.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devlikebear/tars/releases/download/v0.74.0/tars_0.74.0_darwin_arm64.tar.gz"
      sha256 "ff78ba37048ddee06820fdfbbf2c5132a2681a62f9e798dcca331daac3ba7085"
    else
      url "https://github.com/devlikebear/tars/releases/download/v0.74.0/tars_0.74.0_darwin_amd64.tar.gz"
      sha256 "b8fde4d636536f74c8832fc0c2459ea06559e98319b08e2e2575d5d83ad0dcf5"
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
