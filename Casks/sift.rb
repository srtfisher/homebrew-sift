cask "sift" do
  version "0.1.2"
  sha256 "ccdbeb8fd5ee988a5fe3a4f88b5b00bef3e0cd1ef46dd80d29c3b7205aa5b97c"

  url "https://github.com/srtfisher/sift/releases/download/v#{version}/Sift.dmg"
  name "Sift"
  desc "Takes notes from calls and keeps them as local files"
  homepage "https://github.com/srtfisher/sift"

  livecheck do
    url :url
    strategy :github_latest
  end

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
