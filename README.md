# EPS Quick Look

EPS Quick Look is a macOS app and Quick Look extension for previewing EPS and PostScript files in Finder. It also generates thumbnails for EPS files.

![EPS Quick Look preview](assets/Demo.png)

## Install

Homebrew:
```bash
brew install --cask flewgg/tap/eps-quick-look
```

Or [download the latest release from GitHub](https://github.com/flewgg/EPS-Quick-Look/releases/latest).

## Requirements

- macOS 15.6 (Sequoia) or later

## Development

Run the parser, renderer and settings tests without building the app or its extensions.

```sh
xcodebuild test -project 'EPS Quick Look.xcodeproj' -scheme 'EPS Quick Look Tests' \
  -destination 'platform=macOS' CODE_SIGNING_ALLOWED=NO
```

Use the regular `EPS Quick Look` scheme to check the app and extension bundles.

## Join Discord

Want to report a bug, suggest a feature, or follow development? Join our Discord server.

[Join the Discord](https://discord.gg/KUY56kppHn)

## Acknowledgements

EPS Quick Look bundles Ghostscript for PostScript parsing/rendering and [Sparkle](https://github.com/sparkle-project/Sparkle) for app updates. The About tab includes an acknowledgements window with both licenses.
