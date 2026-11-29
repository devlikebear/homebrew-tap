class Tars < Formula
  desc "Local-first automation runtime written in Go"
  homepage "https://github.com/devlikebear/tars"
  version "0.73.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devlikebear/tars/releases/download/v0.73.0/tars_0.73.0_darwin_arm64.tar.gz"
      sha256 "66dc9ac47a79ead77761117c72f02a72c3c50324bd9d01302cfd3f38d8805de2"
    else
      url "https://github.com/devlikebear/tars/releases/download/v0.73.0/tars_0.73.0_darwin_amd64.tar.gz"
      sha256 "87767044993a11b7b482e3eee12e603adfe3384eab6705e0140a1a32bc76523e"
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
