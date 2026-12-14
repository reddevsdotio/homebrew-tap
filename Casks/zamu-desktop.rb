# Written by the release workflow of reddevsdotio/zamu from docker/homebrew/zamu-desktop.rb.template.
# Changes made here are overwritten by the next release.
cask "zamu-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.16.0"
  sha256 arm:   "0e35b08a5946dec9cf798b7b525207ec5a970ecd522322df3f6718a3c06975f6",
         intel: "5ca779549d9b2ab4c6b8603b9fcdf8d10327d68977499cf9cec7752fd2021953"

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
