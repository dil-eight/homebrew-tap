# Homebrew tap for Runnir

[Runnir](https://www.runnir.com) is a native macOS app to launch GitHub Actions workflows, test them locally and watch every pipeline. This tap installs the signed and notarized build from [GitHub Releases](https://github.com/dil-eight/runnir/releases).

```sh
brew install --cask dil-eight/tap/runnir
```

Runnir is in alpha, so the cask installs the newest release, pre-releases included. It needs macOS 15 or newer.

## Update and remove

```sh
brew upgrade --cask runnir
brew uninstall --cask runnir
```

`brew uninstall --cask --zap runnir` also deletes the app's data on this Mac (workspaces, saved runs, caches, logs). Your GitHub sign-in is kept in the macOS Keychain and is not removed by Homebrew; sign out in Runnir first if you want it gone.

## How the cask follows releases

`.github/workflows/update-cask.yml` runs every hour. It reads the newest published release of [dil-eight/runnir](https://github.com/dil-eight/runnir), takes the version and the SHA-256 of `Runnir-v<version>.dmg` from it and commits the change to `Casks/runnir.rb`. `.github/workflows/tests.yml` styles and audits the cask and installs it on a macOS runner on every change, so a broken cask shows up here before it reaches anyone.

## License

Apache License 2.0, as Runnir.
