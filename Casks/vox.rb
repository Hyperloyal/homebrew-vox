cask "vox" do
  version "1.3.1"
  sha256 "a2191e65a3fbaa05c05b1f4196fecd7faf18b5be09b48fdcf43518404eaf9c1b"

  url "https://hyperloyal.com/vox/Vox-#{version}.dmg"
  name "Vox"
  desc "Voice-to-text for macOS — on-device, private, instant"
  homepage "https://vox.hyperloyal.com"

  auto_updates true
  depends_on macos: ">= :sonoma"

  livecheck do
    url "https://hyperloyal.com/vox/appcast.xml"
    strategy :sparkle, &:short_version
  end

  app "Vox.app"

  uninstall quit: "com.hyperloyal.vox"

  zap trash: [
    "~/Library/Application Support/FluidAudio",
    "~/Library/Caches/com.hyperloyal.vox",
    "~/Library/Logs/Vox",
    "~/Library/Preferences/com.hyperloyal.vox.plist",
  ]
end
