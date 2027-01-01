cask "nubo-dock" do
  version "0.1.4"
  sha256 "a33651dd978ee2a8e52d47d01e2e7264e90cb8c5d3ab153cc210c671f80ddff3"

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
