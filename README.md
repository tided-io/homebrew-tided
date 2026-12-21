# homebrew-tided

Official Homebrew tap for [TIDED](https://tided.io) (`tided-io/tided`, Apache-2.0).

## Install

```sh
brew install tided-io/tided/tided
```

This builds the standalone static `CGO_ENABLED=0` Go binary directly from the signed Git tag (`v0.1.0-rc.1`), so macOS users get zero Gatekeeper warnings.

Once Apple Developer Organization notarization is provisioned for `v0.1.0`, a signed and notarized binary Cask (`Casks/tided.rb`) will ship alongside this source-build Formula.

## Background daemon

```sh
tided install             # registers per-user launchd agent (no root)
tided status              # inspect modules, freshness, and learned recipes
tided uninstall           # removes agent; preserves local store unless --purge
```
