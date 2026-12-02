cask "obsidian-swift" do
  version "0.2.0"
  sha256 "d2e87621f7adc681b2235f94679fa4dac7dd0a132c497e6a0ce3faea3ec8abb8"

  url "https://github.com/eduardoborges/obsidian-swift/releases/download/v#{version}/ObsidianSwift.dmg"
  name "Obsidian Swift"
  desc "SwiftUI client for Obsidian vaults"
  homepage "https://github.com/eduardoborges/obsidian-swift"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "ObsidianSwift.app"

  uninstall quit: "dev.obsidianswift.app"

  zap trash: [
    "~/Library/Application Scripts/dev.obsidianswift.app",
    "~/Library/Containers/dev.obsidianswift.app",
  ]
end
