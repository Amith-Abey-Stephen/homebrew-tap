class Wallvid < Formula
  desc "Play a folder of videos as your macOS desktop wallpaper"
  homepage "https://github.com/Amith-Abey-Stephen/wallvid"
  url "https://github.com/Amith-Abey-Stephen/wallvid/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "822785b2c8c9d50beb3d71772d02cda13b4bd20f7d0f45b8078e53f11fefde12"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/wallvid"
  end

  def caveats
    <<~EOS
      wallvid is installed!

      To get started, type:

          wallvid

      It asks a few simple questions (like which folder of videos to use)
      and then starts your video wallpaper.

      Later, type "wallvid" again for a menu to pause, skip to the next
      video, change folders, or stop. Type "wallvid help" to see everything.

      To remove wallvid completely:

          wallvid login off && wallvid stop && brew uninstall wallvid
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wallvid --version")
  end
end
