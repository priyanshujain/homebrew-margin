cask "margin-calendar" do
  version "0.0.9"
  sha256 "c82f9081990c66801f9ee6c110144c69b3a0ecf961dcbf703755ef267453f2b0"

  url "https://github.com/priyanshujain/margin/releases/download/calendar-v#{version}/Margin.Calendar_#{version}_universal.dmg",
      verified: "github.com/priyanshujain/margin/"
  name "Margin Calendar"
  desc "Keyboard-driven calendar for Google Calendar"
  homepage "https://github.com/priyanshujain/margin"

  livecheck do
    url "https://github.com/priyanshujain/margin"
    regex(/^calendar-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on :macos

  app "Margin Calendar.app"

  zap trash: [
    "~/Library/Application Support/studio.margin.calendar",
    "~/Library/Caches/studio.margin.calendar",
    "~/Library/HTTPStorages/studio.margin.calendar",
    "~/Library/Preferences/studio.margin.calendar.plist",
    "~/Library/Saved Application State/studio.margin.calendar.savedState",
    "~/Library/WebKit/studio.margin.calendar",
  ]
end
