cask "beatra" do
  arch arm: "arm64", intel: "x64"

  version "0.3.22"
  sha256 arm:   "37d7149caeef5b6406903d61d29fbe12a988cd6548ed70770c5af628b4d82db9",
         intel: "712629e4f70c445e05665848bf84f23b75120c60f474047e0b8ed5c54ec99551"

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
