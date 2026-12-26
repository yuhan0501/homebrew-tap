cask "magictap" do
  version "1.0.1"
  sha256 "5fb25ea651c9ca5826bbc94d93cfac24449ae517ac12be125c338cb5ff1e18b9"

  url "https://github.com/yuhan0501/MagicTap/releases/download/v#{version}/MagicTap-#{version}-universal.dmg"
  name "MagicTap"
  desc "Zone tap-to-click, palm rejection, and gesture customization for Magic Mouse"
  homepage "https://magictap.himenu.vip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MagicTap.app"

  zap trash: [
    "~/Library/Application Support/MagicTap",
    "~/Library/Logs/magictap-events.log",
    "~/Library/Logs/magictap.log",
    "~/Library/Preferences/vip.himenu.magictap.plist",
  ]
end
