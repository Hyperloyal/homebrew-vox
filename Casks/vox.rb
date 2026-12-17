cask "vox" do
  version "1.4.2"
  sha256 "d8f0ab0566e8a0eb499db24a84206bba8486e06ee288101fb6197ad0c323944e"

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
