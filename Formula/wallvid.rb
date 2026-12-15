class Wallvid < Formula
  desc "Turn your videos into a live desktop wallpaper"
  homepage "https://github.com/Amith-Abey-Stephen/wallvid"
  url "https://github.com/Amith-Abey-Stephen/wallvid/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "19a0e3ac2ba7ca79fa7c371505eeec2556dc97249426461d7649d205a5f158ed"
  license "MIT"

  bottle do
    root_url "https://github.com/Amith-Abey-Stephen/wallvid/releases/download/v0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cb5974e92083d0acd08d5b34a9d6877733a69c6a72669033027aef507ab71961"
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
