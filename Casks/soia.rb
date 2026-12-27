cask "soia" do
  arch arm: "arm64", intel: "x64"

  version "0.2.16"
  sha256 arm:   "8fa58dee30f18a3d974d7465881698391846052a2c4eaf7197f3ade53c18ecfb",
         intel: "1f6b8851c7738352cfaa9f0a7ea4ad77c6e84d7c20874104dcaee03c3c6e7379"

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
