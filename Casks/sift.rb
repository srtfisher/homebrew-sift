cask "sift" do
  version "0.1.9"
  sha256 "878a84028932d5cab8b4065b87e1556177679ed10b08111a38ef17c2c916e501"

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
