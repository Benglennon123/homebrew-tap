cask "tandem-browser" do
  version "0.2.5"
  sha256 "dde172100566d9cebfcc9caf37d5a925c056c99b4f74aafaa78e82c3baec25ff"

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
