cask "beatra" do
  arch arm: "arm64", intel: "x64"

  version "0.3.11"
  sha256 arm:   "8144e1dda96423858f6d171d794439fed756331cb5d33e0bfa4ecd72002fa153",
         intel: "989fc017d6aeefbd0272a864d6c1ad738e015eddac556334a57ee692c3c086e3"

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
