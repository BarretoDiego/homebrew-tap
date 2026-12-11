# AltSpace tap

Homebrew cask for [AltSpace](https://altspace.diegobarreto.dev/), the macOS app that gives you a
Spaces overview with live previews, a window and app switcher, Exposé, Snap and a Launchpad.

```sh
brew install --cask barretodiego/tap/altspace
```

or, if you prefer to tap first:

```sh
brew tap barretodiego/tap
brew install --cask altspace
```

The cask downloads the signed DMG from the [releases](https://github.com/BarretoDiego/altspace/releases)
and installs it into `/Applications`. Because Homebrew fetches it with `curl`, macOS never marks it
as coming from the internet, so there is no Gatekeeper prompt — the same advantage as the
[Terminal one-liner](https://altspace.diegobarreto.dev/install.sh).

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
