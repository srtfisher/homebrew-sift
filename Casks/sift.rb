cask "sift" do
  version "0.1.7"
  sha256 "ea0c99d4d93a03256a046c6206bbb040755fa0e9ed95d06f880339406bb7b5ea"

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
