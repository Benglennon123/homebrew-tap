cask "tandem-browser" do
  version "0.2.6"
  sha256 "5eb49a6cc13f3356b6b2cfd1130db5a72397ad998d13bec0b43dfef3574bd4f9"

  url "https://github.com/Benglennon123/tandem/releases/download/v#{version}/tandem.dmg"
  name "tandem"
  desc "Web browser that feels instant and stays light on memory"
  homepage "https://tandem-browser.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "tandem.app"

  zap trash: [
    "~/Library/Application Support/tandem",
    "~/Library/Caches/com.tandem-browser.tandem",
    "~/Library/HTTPStorages/com.tandem-browser.tandem",
    "~/Library/HTTPStorages/com.tandem-browser.tandem.binarycookies",
    "~/Library/Logs/tandem",
    "~/Library/Preferences/com.tandem-browser.tandem.plist",
  ]
end
