# Homebrew tap for Utanabi

[Utanabi](https://github.com/JasonPKnoll/utanabi) is an app for learning Japanese through song lyrics.

```sh
brew tap jasonpknoll/utanabi
brew trust jasonpknoll/utanabi
brew install --cask jasonpknoll/utanabi/utanabi
```

Homebrew loads a tap's casks only once you trust the tap. Utanabi isn't notarized by Apple yet, so once the
download has passed its SHA-256 check, the cask clears macOS's quarantine flag from Utanabi.app, and it opens the
first time without a trip to Privacy & Security.

The cask is written by Utanabi's release workflow for each release (`scripts/update-cask.sh`), with the download's
SHA-256 from the release. The app updates itself from Settings, so `brew upgrade` leaves it alone unless you pass
`--greedy`.
