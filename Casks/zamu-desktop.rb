# Written by the release workflow of reddevsdotio/zamu from docker/homebrew/zamu-desktop.rb.template.
# Changes made here are overwritten by the next release.
cask "zamu-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.17.0"
  sha256 arm:   "1c9e5c0b3e87023faf11589af07431b1def4e85347967e20870450575061eb23",
         intel: "794c0ab44d09782b423a94466179c33e5af6be54199c6bdcb00e69a1e7bf3517"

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
