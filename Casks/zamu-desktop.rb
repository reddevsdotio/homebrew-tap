# Written by the release workflow of reddevsdotio/zamu from docker/homebrew/zamu-desktop.rb.template.
# Changes made here are overwritten by the next release.
cask "zamu-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.18.0"
  sha256 arm:   "bdb371a034878302fc460172d3756825582dd0832a5957d5411e8814c0a30dcf",
         intel: "f8e2ea0cd5645e799407659299fb028529febcb27f305b36b7d9e050eba1a829"

  url "https://github.com/reddevsdotio/zamu/releases/download/#{version}/Zamu-#{version}-#{arch}.dmg"
  name "Zamu"
  desc "Desktop app for Zamu, self-hosted project management for AI agents"
  homepage "https://github.com/reddevsdotio/zamu"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Zamu.app"

  zap trash: [
    "~/.local/state/zamu/desktop.json",
    "~/Library/Application Support/Zamu",
    "~/Library/Caches/io.reddevs.Zamu",
    "~/Library/Caches/io.reddevs.Zamu.ShipIt",
    "~/Library/Caches/zamu-desktop-updater",
    "~/Library/Logs/Zamu",
    "~/Library/Preferences/io.reddevs.Zamu.plist",
    "~/Library/Saved Application State/io.reddevs.Zamu.savedState",
  ]
end
