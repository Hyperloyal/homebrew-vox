cask "vox" do
  version "1.2.0"
  sha256 "PLACEHOLDER_UNTIL_FIRST_RELEASE"

  url "https://gitlab.com/hyperloyal/boomerang/_vox_apps/-/releases/v#{version}/downloads/Vox-#{version}.dmg"
  name "Vox"
  desc "Voice-to-text for macOS — on-device, private, instant"
  homepage "https://hyperloyal.com/vox"

  depends_on macos: ">= :sonoma"

  app "Vox.app"

  zap trash: [
    "~/Library/Caches/com.hyperloyal.vox",
    "~/Library/Logs/Vox",
    "~/Library/Preferences/com.hyperloyal.vox.plist",
  ]
end
