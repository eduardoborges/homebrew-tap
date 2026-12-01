cask "obsidian-swift" do
  version "0.1.0"
  sha256 "bcc5aa283d953a302ab4a42a7883d33178ab2187a64ba4012136cfadd071e264"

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
