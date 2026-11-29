# Written by the release workflow of reddevsdotio/zamu from docker/homebrew/zamu-desktop.rb.template.
# Changes made here are overwritten by the next release.
cask "zamu-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.14.0"
  sha256 arm:   "c0ec3fc77ec5642a57cccb1eecab9a0d82a63e6ee7680a50c9b1210cfb5c4b2b",
         intel: "5ef0347b277de3f67cc0feb37ce10cac9ebeca5b38892af254d5d8f70952b42d"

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
