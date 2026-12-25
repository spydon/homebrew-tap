cask "open-video-enhancer" do
  version "1.14.1"
  sha256 "ad41f4e5e0969bbe82a00c8d15cae619e6c2c87b68af2770f2299892fffb0cc0"

  url "https://github.com/spydon/open_video_enhancer/releases/download/v#{version}/Open-Video-Enhancer-#{version}-macos.dmg"
  name "Open Video Enhancer"
  desc "Enhance old and new videos while keeping their original character"
  homepage "https://openvideoenhancer.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Open Video Enhancer.app"
  # The executable finds its bundle through the path it is started from, so
  # the command is a script that starts it inside the application.
  command_wrapper "open-video-enhancer",
                  executable: "#{appdir}/Open Video Enhancer.app/Contents/MacOS/open_video_enhancer"

  zap trash: [
    "~/Library/Application Support/Open Video Enhancer",
    "~/Library/Caches/com.openvideoenhancer.openVideoEnhancer",
    "~/Library/HTTPStorages/com.openvideoenhancer.openVideoEnhancer",
    "~/Library/Preferences/com.openvideoenhancer.openVideoEnhancer.plist",
    "~/Library/Saved Application State/com.openvideoenhancer.openVideoEnhancer.savedState",
  ]
end
