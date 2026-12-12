cask "open-video-enhancer" do
  version "1.8.0,14"
  sha256 "e5cc73c8e01d5f94f4e244ba212229bf56edf83b0ac19f83027fa2edf3328893"

  url "https://github.com/spydon/open_video_enhancer/releases/download/v#{version.csv.first}%2B#{version.csv.second}/Open-Video-Enhancer-#{version.csv.first}-macos.dmg",
      verified: "github.com/spydon/open_video_enhancer/"
  name "Open Video Enhancer"
  desc "Enhance old and new videos while keeping their original character"
  homepage "https://openvideoenhancer.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)\+(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: ">= :monterey"

  app "Open Video Enhancer.app"
  # The executable finds its bundle through the path it is started from, so
  # the command is a small script that starts it inside the application.
  shimscript = "#{staged_path}/open-video-enhancer.wrapper.sh"
  binary shimscript, target: "open-video-enhancer"

  preflight do
    File.write shimscript, <<~EOS
      #!/bin/sh
      exec '#{appdir}/Open Video Enhancer.app/Contents/MacOS/open_video_enhancer' "$@"
    EOS
  end

  zap trash: [
    "~/Library/Application Support/Open Video Enhancer",
    "~/Library/Caches/com.openvideoenhancer.openVideoEnhancer",
    "~/Library/HTTPStorages/com.openvideoenhancer.openVideoEnhancer",
    "~/Library/Preferences/com.openvideoenhancer.openVideoEnhancer.plist",
    "~/Library/Saved Application State/com.openvideoenhancer.openVideoEnhancer.savedState",
  ]
end
