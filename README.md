# Nubo's Homebrew tap

    brew install --cask nubosoftware/tap/nubo-dock

This installs [Nubo Dock](https://github.com/nubosoftware/dock), an open source remote desktop for Macs. It needs a Mac with Apple silicon and macOS 15 or newer. The cask downloads the signed and notarized disk image from [its releases](https://github.com/nubosoftware/dock/releases).

Nubo Dock [updates itself](https://github.com/nubosoftware/dock#updates). To update it with Homebrew instead, run `brew upgrade --cask nubo-dock`.

To remove it, run `brew uninstall --cask nubo-dock`. Add `--zap` to remove its settings too.

Report problems with the app [in its own repository](https://github.com/nubosoftware/dock/issues).

## After a release of Nubo Dock

Do this once the release is marked as latest. Change `version` and `sha256` in `Casks/nubo-dock.rb`, and push. The checksum is in `Nubo-Dock.dmg.sha256` in the release. The test then installs and removes the app on a clean Mac.

If a release is withdrawn, put the version before it back here too.
