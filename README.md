# homebrew-wilson

Homebrew tap for [Wilson](https://github.com/beng90/wilson-js) — a desktop AI chat client for macOS.

## Install

```bash
brew tap beng90/wilson
brew install --cask wilson
```

## Upgrade

```bash
brew upgrade --cask wilson
```

## Uninstall

```bash
brew uninstall --cask wilson
brew untap beng90/wilson
```

## Why Homebrew?

Wilson is distributed as an unsigned macOS app (no paid Apple Developer ID).
Installing via Homebrew Cask automatically removes the `com.apple.quarantine`
attribute, so the app launches without the macOS "cannot be opened because
Apple cannot check it for malicious software" warning.

If you download the DMG manually from
[Releases](https://github.com/beng90/wilson-js/releases) instead, you'll need
to approve the app once via **System Settings → Privacy & Security → "Open
Anyway"**.

## Auto-update

The cask in this tap is bumped automatically by the
[`release.yml`](https://github.com/beng90/wilson-js/blob/master/.github/workflows/release.yml)
workflow in the main Wilson repo on every new tagged release. New versions
appear here within a few minutes after a `v*` tag is pushed.

To enable auto-bump on the Wilson side, the following must be configured in
`beng90/wilson-js`:

- Repository variable `HOMEBREW_TAP_ENABLED` = `true`
- Repository secret `CASK_REPO_TOKEN` — fine-grained PAT with
  `Contents: read+write` permission on `beng90/homebrew-wilson`
