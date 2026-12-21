cask "beatra" do
  arch arm: "arm64", intel: "x64"

  version "0.3.9"
  sha256 arm:   "03ca55fa1c98c995b7cd16f005fd1026ca96189b44b52a56dfedfe910d47579a",
         intel: "fbca2ba314f03d2607bc123c6ebf8e7105fb38e413c3a004954fefddf43028b3"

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
  depends_on macos: ">= :mojave"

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
