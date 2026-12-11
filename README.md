# Homebrew tap for Utanabi

[Utanabi](https://utanabi.com) is an app for learning Japanese through song lyrics.

```sh
brew install --cask ekobia/utanabi/utanabi
```

With the cask's full name, `brew install` taps this tap and trusts the Utanabi cask itself, so there's nothing else to
run. Utanabi isn't notarized by Apple yet, so once the
download has passed its SHA-256 check, the cask clears macOS's quarantine flag from Utanabi.app, and it opens the
first time without a trip to Privacy & Security.

The cask is written by Utanabi's release workflow for each release (`scripts/update-cask.sh`), with the download's
SHA-256 from the release. The app updates itself from Settings, so `brew upgrade` leaves it alone unless you pass
`--greedy`.
