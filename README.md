# Homebrew tap for procly

[procly](https://github.com/itsahmadnyc/procly) is a process manager with a web panel, health checks and alerts.

```sh
brew install itsahmadnyc/tap/procly
```

Works on macOS and Linux (Intel and ARM). To upgrade: `brew update && brew upgrade procly`, then restart the daemon (`procly kill`, then start your apps or `procly resurrect`).

The formula uses the release archives from GitHub and their checksums. It is generated from each release's `checksums.txt` with `scripts/brew-formula.sh` in the procly repository.
