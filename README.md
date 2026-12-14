# Homebrew tap for Runnir

[Runnir](https://www.runnir.com) is a native macOS app to launch GitHub Actions workflows, test them locally and watch every pipeline. This tap installs the signed and notarized build from [GitHub Releases](https://github.com/dil-eight/runnir/releases).

```sh
brew install --cask dil-eight/tap/runnir
```

Runnir is in alpha, so the cask installs the newest release, pre-releases included. It needs macOS 15 or newer.

## Command line

The `runnir` command line works with or without the app, on macOS and Linux:

```sh
brew install dil-eight/tap/runnir-cli
```

The formula installs the archive of the same release: `runnir`, the `act` it runs jobs with and, on a Mac, the signed and notarized Keychain helper that lets it use the app's GitHub sign-in and saved values. See [Command line](https://www.runnir.com/docs/command-line) for what it does.

## Update and remove

```sh
brew upgrade --cask runnir
brew uninstall --cask runnir
brew upgrade runnir-cli
brew uninstall runnir-cli
```

`brew uninstall --cask --zap runnir` also deletes the app's data on this Mac (workspaces, saved runs, caches, logs). Your GitHub sign-in is kept in the macOS Keychain and is not removed by Homebrew; sign out in Runnir first if you want it gone.

## How the cask and the formula follow releases

`.github/workflows/update-cask.yml` runs every hour. It reads the newest published release of [dil-eight/runnir](https://github.com/dil-eight/runnir), takes the version and the SHA-256 of `Runnir-v<version>.dmg` for `Casks/runnir.rb` and of the four `runnir-cli-<version>-<os>-<arch>.tar.gz` archives for `Formula/runnir-cli.rb`, and commits the change. The formula changes only once all four archives are on the release. `.github/workflows/tests.yml` styles and audits both on every change, installs the cask on a macOS runner and the formula on macOS and Linux runners, so a broken cask or formula shows up here before it reaches anyone.

## License

Apache License 2.0, as Runnir.
