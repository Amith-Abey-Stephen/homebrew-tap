class Wallvid < Formula
  desc "Turn your videos into a live desktop wallpaper"
  homepage "https://github.com/Amith-Abey-Stephen/wallvid"
  url "https://github.com/Amith-Abey-Stephen/wallvid/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "6cd13178c9a02c8dd83311af64a5a1ea1f608a398ecf199267485a6375cf58e3"
  license "MIT"

  bottle do
    root_url "https://github.com/Amith-Abey-Stephen/wallvid/releases/download/v0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "12ce15b5ac35ca4f0356b260b86115caa6ed44d1ba3a6646a9ded48370ef6c5b"
  end

  depends_on macos: :sonoma

  def install
    ohai "Building wallvid for your Mac (about a minute)…"
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/wallvid"
  end

  def caveats
    <<~EOS

      ██╗    ██╗  █████╗  ██╗      ██╗      ██╗   ██╗ ██╗ ██████╗
      ██║    ██║ ██╔══██╗ ██║      ██║      ██║   ██║ ██║ ██╔══██╗
      ██║ █╗ ██║ ███████║ ██║      ██║      ██║   ██║ ██║ ██║  ██║
      ██║███╗██║ ██╔══██║ ██║      ██║      ╚██╗ ██╔╝ ██║ ██║  ██║
      ╚███╔███╔╝ ██║  ██║ ███████╗ ███████╗  ╚████╔╝  ██║ ██████╔╝
       ╚══╝╚══╝  ╚═╝  ╚═╝ ╚══════╝ ╚══════╝   ╚═══╝   ╚═╝ ╚═════╝
      video wallpaper for your Mac · v#{version}

      ✓ Installed! To set up your wallpaper, type:

          wallvid

      ──────────────────────────────────────────────────────────────
      Help       wallvid help
      Uninstall  wallvid login off && wallvid stop && brew uninstall wallvid
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wallvid --version")
  end
end
