# phanvanquyen/homebrew-tap

Homebrew tap for [Lucie](https://phanvanquyen.github.io/lucie/) — a desktop API
client with API tests, load tests and a command line.

## Install

```sh
brew install --cask phanvanquyen/tap/lucie
```

Lucie is signed ad-hoc, not notarized by Apple, so macOS quarantines the
download. Clear the quarantine flag once, before the first launch:

```sh
xattr -dr com.apple.quarantine "/Applications/Lucie.app"
```

Then open Lucie from Applications. The `lucie` command is on your PATH.

## Upgrade

```sh
brew upgrade --cask lucie
```

## Uninstall

```sh
brew uninstall --cask lucie        # remove the app and the lucie command
brew uninstall --zap --cask lucie  # also remove Lucie's data in ~/Library
```
