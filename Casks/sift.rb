cask "sift" do
  version "0.1.10"
  sha256 "ebdd1e28c1d0144c06391f9a2799b760eaef8d489cae4951e673e5323942f0ea"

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
