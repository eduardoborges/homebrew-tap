cask "droidhub" do
  version "0.5.0"
  sha256 "cb2936e48409cafe171d3ed2bbdcf23833c09216ec468700494e0931f15f6a52"

  url "https://github.com/eduardoborges/droidhub/releases/download/v#{version}/DroidHub.dmg"
  name "DroidHub"
  desc "Android device hub with a live, clickable emulator screen"
  homepage "https://github.com/eduardoborges/droidhub"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "DroidHub.app"

  zap trash: [
    "~/Library/Preferences/com.eduardo.droidhub.plist",
    "~/Library/Saved Application State/com.eduardo.droidhub.savedState",
  ]
end
