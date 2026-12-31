# Homebrew Tap for PrismTV

Official Homebrew Cask tap for [PrismTV](https://github.com/JithendraNara/PrismTV) — a native macOS 26+ SwiftUI IPTV player with Liquid Glass UI and real-time Metal 4K neural upscaling.

## Install

```bash
brew install --cask jithendranara/tap/prismtv
```

## Upgrade

```bash
brew upgrade --cask jithendranara/tap/prismtv
```

## Requirements & Signing Note

- **macOS 26.0+** on **Apple Silicon (`arm64`)**
- Community releases are **ad-hoc signed** (not Apple Developer ID notarized). The cask automatically clears the `com.apple.quarantine` attribute on `/Applications/PrismTV.app` after installation.
- PrismTV is strictly a client media player and bundles no channels, playlists, streams, or subscriptions.
