cask "tandem-browser" do
  version "0.3.2"
  sha256 "ce83139017aa0245b94ffe42f2a598a30fa924a1d3407b5bd0be92ef873b0463"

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
