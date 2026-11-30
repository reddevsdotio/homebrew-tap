# Written by the release workflow of reddevsdotio/zamu from docker/homebrew/zamu-desktop.rb.template.
# Changes made here are overwritten by the next release.
cask "zamu-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.15.0"
  sha256 arm:   "ea3cf87141ea71a792a6ed3a114a1f74847db10797dc58f6336d1c7db0477c55",
         intel: "f79d173aa1c9399e98509511e265bbe84d539254dd4c6586c7f0dc9159c39e69"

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
