cask "beatra" do
  arch arm: "arm64", intel: "x64"

  version "0.3.18"
  sha256 arm:   "195febcc7e1da949cc3f47c904b9fd96087a75df21354ff47b7a015214a7c65c",
         intel: "6d921587e5f22c8761246e5055cc565e0927f5b71aab6f9ec1607cbc2972c79a"

  url "https://github.com/umutxyp/beatra-player/releases/download/v#{version}/Beatra-#{version}-macOS-#{arch}.dmg",
      verified: "github.com/umutxyp/beatra-player/"
  name "Beatra"
  desc "Music player for your Beatra library, playlists, radio and lyrics"
  homepage "https://beatra.app/desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Beatra.app"

  zap trash: [
    "~/Library/Application Support/app.beatra.desktop",
    "~/Library/Caches/app.beatra.desktop",
    "~/Library/Logs/app.beatra.desktop",
    "~/Library/Preferences/app.beatra.desktop.plist",
    "~/Library/Saved Application State/app.beatra.desktop.savedState",
    "~/Library/WebKit/app.beatra.desktop",
  ]
end
