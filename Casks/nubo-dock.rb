cask "nubo-dock" do
  version "0.1.5"
  sha256 "ed352f39231cc7691be156346039eced292d8ad526cbd0e1a61cafe03e8ee5af"

  url "https://github.com/nubosoftware/dock/releases/download/v#{version}/Nubo-Dock.dmg"
  name "Nubo Dock"
  desc "Remote desktop for Macs"
  homepage "https://github.com/nubosoftware/dock"

  # Only the release marked as latest: a pre-release is still being tried out.
  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Nubo Dock.app"

  uninstall quit: "com.nubosoftware.dock"

  # The Mac's key and saved passwords are in the login keychain, which zap cannot clean.
  zap trash: [
    "~/Library/Caches/com.nubosoftware.dock",
    "~/Library/HTTPStorages/com.nubosoftware.dock",
    "~/Library/HTTPStorages/com.nubosoftware.dock.binarycookies",
    "~/Library/Preferences/com.nubosoftware.dock.plist",
  ]
end
