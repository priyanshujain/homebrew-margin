cask "margin-calendar" do
  version "0.0.8"
  sha256 "42e9716b8b05f245487e7196a3deb7b411d4a38d475e0651c86a2e73d8ba4a9b"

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
