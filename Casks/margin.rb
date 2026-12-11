cask "margin" do
  version "0.1.21"
  sha256 "2db71bd621a066c625b5931f680bb78dc91601a4110703bfc558d07d435d4fdd"

  url "https://github.com/priyanshujain/margin/releases/download/margin-v#{version}/Margin_#{version}_universal.dmg",
      verified: "github.com/priyanshujain/margin/"
  name "Margin"
  desc "Offline writing studio that exports print-ready and ebook files"
  homepage "https://margin.73ai.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Margin.app"

  zap trash: [
    "~/Library/Application Support/studio.margin.app",
    "~/Library/Caches/studio.margin.app",
    "~/Library/HTTPStorages/studio.margin.app",
    "~/Library/Preferences/studio.margin.app.plist",
    "~/Library/Saved Application State/studio.margin.app.savedState",
    "~/Library/WebKit/studio.margin.app",
  ]
end
