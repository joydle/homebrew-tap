cask "winch" do
  version "1.1.0"
  sha256 "1a63892aa8872cf0fda6a7d8e3d8ad8c1a698c0bb481607ee336e90d10abfdd4"

  url "https://dl.getwinch.app/releases/Winch-#{version}.dmg"
  name "Winch"
  desc "App Store and Google Play optimization, run by your coding agent"
  homepage "https://getwinch.app/"

  livecheck do
    url "https://dl.getwinch.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "Winch.app"

  zap trash: [
    "~/.agents/skills/winch",
    "~/.claude/skills/winch",
    "~/Library/Application Support/dev.joydle.winch",
    "~/Library/Caches/dev.joydle.winch",
    "~/Library/HTTPStorages/dev.joydle.winch",
    "~/Library/Preferences/dev.joydle.winch.plist",
    "~/Library/Saved Application State/dev.joydle.winch.savedState",
    "~/Library/WebKit/dev.joydle.winch",
  ]
end
