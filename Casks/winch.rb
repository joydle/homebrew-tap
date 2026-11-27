cask "winch" do
  version "1.0.1"
  sha256 "b0e8ab77f099dc3a9b3b9251277ac1da0e8c217bdfeb3c01d8cc84b31ee68078"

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
