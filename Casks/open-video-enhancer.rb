cask "open-video-enhancer" do
  version "1.16.0"
  sha256 "3ee473432a308163a1c68028382fa19f50da3d805a2be432d5a342293c5e77f7"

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
