cask "morphic" do
  arch arm: "arm64", intel: "x64"

  version "0.3.6"
  sha256 arm:   "07df3798ec112f89af0a84ba042b635ed4965611c64236ad1998c5408ca7755a",
         intel: "baf21779f381937f402fd3008772fe7aedfd9c267638b286791514abe32bd73f"

  url "https://api.morphicbrowser.com/v1/releases/Morphic-#{version}-macos-#{arch}.dmg"
  name "Morphic"
  desc "Antidetect browser with profiles, proxies and scripts"
  homepage "https://morphicbrowser.com/"

  livecheck do
    url "https://api.morphicbrowser.com/v1/update?platform=macos-#{arch}&version=0.0.1"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Morphic.app"

  zap trash: [
    "~/Library/Application Support/Morphic",
    "~/Library/Preferences/com.morphicbrowser.morphic.plist",
    "~/Library/Saved Application State/com.morphicbrowser.morphic.savedState",
  ]
end
