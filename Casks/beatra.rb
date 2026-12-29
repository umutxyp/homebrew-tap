cask "beatra" do
  arch arm: "arm64", intel: "x64"

  version "0.3.25"
  sha256 arm:   "f2726f7b05fd4b814c4b6854ff8a29ab5e4bff936dc8d9c7ba1f543799e0ff83",
         intel: "ff25f52ee58f517ea22c24b7e9f04b39b52a9a2fd6537f18a4cbca28ec1293e5"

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
