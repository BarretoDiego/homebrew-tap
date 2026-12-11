# AltSpace tap

Homebrew cask for [AltSpace](https://altspace.diegobarreto.dev/), the macOS app that gives you a
Spaces overview with live previews, a window and app switcher, Exposé, Snap and a Launchpad.

```sh
brew tap barretodiego/tap
brew trust barretodiego/tap
brew install --cask altspace
```

`brew trust` is required by current Homebrew for taps outside `homebrew/cask`; on older versions
the line is unnecessary (and unknown), so skip it if your brew does not have it.

The cask downloads the signed DMG from the [releases](https://github.com/BarretoDiego/altspace/releases)
and installs it into `/Applications`. Homebrew marks casks as downloaded, so macOS may ask once:
approve it in System Settings › Privacy & Security › Open Anyway, or clear the flag with
`xattr -dr com.apple.quarantine /Applications/AltSpace.app`. If you want no prompt at all, use the
[Terminal one-liner](https://altspace.diegobarreto.dev/install.sh), which downloads with `curl`.

Already installed from the DMG? `brew install --cask --adopt altspace` adopts the copy in
Applications instead of refusing to install over it.

Upgrade and remove like any other cask:

```sh
brew upgrade --cask altspace
brew uninstall --cask altspace          # keeps your Spaces, names and layouts
brew uninstall --zap --cask altspace    # removes the app's data too
```

## How it is updated

`Casks/altspace.rb` is refreshed by [`.github/workflows/update-cask.yml`](.github/workflows/update-cask.yml):
daily, and on demand with *Actions › Update cask › Run workflow*. It reads the latest release from
the public API, takes the SHA-256 of the DMG and rewrites `version` and `sha256` when they changed,
so the tap never points at a version whose checksum it does not know.

Releases are signed by the project's certificate but not notarized by Apple; that is why this is a
personal tap and not a cask in `homebrew/cask`, which requires notarization.

## Licence

The cask file and this README are GPL-3.0-or-later, like AltSpace itself.
