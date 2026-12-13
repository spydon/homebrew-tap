cask "open-video-enhancer" do
  version "1.11.0,17"
  sha256 "c5f3c77ad40971db02ed33cb9f5a81d7be0403026184987935c82c863be75b29"

  # Releases up to 1.11.0 have a build number in their tag, such as v1.11.0+17,
  # which the version holds after a comma. Later tags are plain, such as v1.12.0.
  url "https://github.com/spydon/open_video_enhancer/releases/download/v#{version.csv.compact.join("%2B")}/Open-Video-Enhancer-#{version.csv.first}-macos.dmg",
      verified: "github.com/spydon/open_video_enhancer/"
  name "Open Video Enhancer"
  desc "Enhance old and new videos while keeping their original character"
  homepage "https://openvideoenhancer.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)(?:\+(\d+))?$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      match[2] ? "#{match[1]},#{match[2]}" : match[1]
    end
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
