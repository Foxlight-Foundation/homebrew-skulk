cask "skulk" do
  version "2.6.1"
  sha256 "c84f57fb550a1d6f119196d9b8acffd24e9648de6c9df600232c00b5bd1dc5ee"

  url "https://releases.foxlight.ai/desktop/macos/#{version}/16/Skulk-2.6.1-16-macOS-arm64.dmg"
  name "Skulk"
  desc "Desktop operator for Skulk clusters"
  homepage "https://github.com/Foxlight-Foundation/Skulk"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Skulk.app"

  # The plugin service Skulk registers for the user would otherwise keep
  # retrying a binary that no longer exists after the app is removed.
  uninstall launchctl: "foundation.foxlight.skulk.plugins",
            delete:    "~/Library/LaunchAgents/foundation.foxlight.skulk.plugins.plist"

  zap trash: [
    "~/Library/Application Support/Skulk",
    "~/Library/Logs/Skulk",
  ]
end
