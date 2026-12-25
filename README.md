# Phosphor for Homebrew

[Phosphor](https://github.com/momenbasel/Phosphor) manages iPhone and iPad devices on macOS 14 Sonoma or later.

## Install the app

Review [the cask](Casks/phosphor.rb). If Homebrew requests approval, use `brew trust --cask momenbasel/phosphor/phosphor` to approve this cask individually.

```bash
brew tap momenbasel/phosphor
brew info --cask momenbasel/phosphor/phosphor
brew install --cask momenbasel/phosphor/phosphor
```

## Check device support

The cask installs `Phosphor.app`. Phosphor uses `pymobiledevice3` for device access. Check whether your shell can find it before troubleshooting the USB connection.

```bash
command -v pymobiledevice3
```

If that prints no path, follow the [backend setup instructions](https://github.com/momenbasel/Phosphor#installation). Then reopen Phosphor and connect the unlocked device.

## Verify and upgrade

Each release uses the same filename, `Phosphor.dmg`. Compare the version in [the cask](Casks/phosphor.rb) with the matching [release tag](https://github.com/momenbasel/Phosphor/releases) before comparing SHA-256 values.

```bash
brew update
brew livecheck --cask momenbasel/phosphor/phosphor
brew fetch --cask momenbasel/phosphor/phosphor
```

The fetch downloads the pinned DMG and prints its checksum. To apply an available upgrade, run `brew upgrade --cask momenbasel/phosphor/phosphor`.

To remove the app, run `brew uninstall --cask momenbasel/phosphor/phosphor`. Separately installed device tools remain installed.
