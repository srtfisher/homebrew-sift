cask "sift" do
  version "0.1.11"
  sha256 "2ea35067f2dc3da882e7b9e17d37041c2b38db5dfa0765b3b41496a380b3aff4"

  url "https://github.com/srtfisher/sift/releases/download/v#{version}/Sift.dmg"
  name "Sift"
  desc "Takes notes from calls and keeps them as local files"
  homepage "https://github.com/srtfisher/sift"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Sift.app"

  uninstall quit: "com.srtfisher.sift"

  zap trash: [
    "~/.config/raycast/extensions/sift",
    "~/Library/Application Support/Sift",
    "~/Library/Preferences/com.srtfisher.sift.plist",
  ]
end
