cask "skulk" do
  version "2.5.0"
  sha256 "c7ba688d1f8706fa4ce2627b7de632b3482a62dea0e68745f1da26857d05ed4c"

  url "https://releases.foxlight.ai/desktop/macos/#{version}/3/Skulk-2.5.0-3-macOS-arm64.dmg"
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
