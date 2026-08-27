cask "vox" do
  version "1.4.0"
  sha256 "d58c3905852be2f5f84c9b3160e931b889a9215debd97fd718219c9ba70497d4"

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
