cask "soia" do
  arch arm: "arm64", intel: "x64"

  version "0.2.15"
  sha256 arm:   "845b56d566c2fa343f4b1fcfd7aa3ff400bd167d52927f0c17a6bf96e34d0062",
         intel: "8454b0f5b53e9c7d8a750eecbaa57e37775eb3f6cf14354f3c4fc699ee09dc2c"

  url "https://github.com/FengZeng/soia/releases/download/v#{version}/Soia-v#{version}-macOS-#{arch}.dmg"
  name "Soia"
  desc "Media player with HDR, Dolby Vision, dual subtitles, and network streaming"
  homepage "https://github.com/FengZeng/soia"

  depends_on :macos

  app "Soia.app"

  zap trash: [
    "~/Library/Application Support/com.soia.player",
    "~/Library/Caches/com.soia.player",
    "~/Library/Preferences/com.soia.player.plist",
    "~/Library/WebKit/com.soia.player",
  ]
end
