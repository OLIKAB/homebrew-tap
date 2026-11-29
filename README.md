# Homebrew tap for Bridge

Bridge is a menu bar app for git repositories, dev servers and coding agents: https://bridge.olikab.com

```sh
brew trust --tap olikab/tap
brew install --cask olikab/tap/bridge
```

Homebrew 7 loads casks from other taps than its own only once they're trusted, hence the first line.

Bridge updates itself from the app, so `brew upgrade` leaves it alone. The cask is updated by each release of https://github.com/OLIKAB/bridge; don't edit it here, edit `scripts/homebrew-cask.rb` there.
