# MemoLine 1.11

MemoLine now includes a complete English interface alongside Simplified Chinese. It follows the first preferred language in macOS when the app starts; Chinese language settings use Simplified Chinese, while all other languages use English.

## What's new

- English and Simplified Chinese app interface
- Localized menu bar commands, memo actions, reminders, alerts and accessibility labels
- English README plus a separate Simplified Chinese README
- Automatic language selection with no account or network connection required

## Requirements

- macOS 14 or later
- Apple Silicon Mac for the published `arm64` package

## Install

1. Download `MemoLine-1.11-macOS-arm64.zip` and `SHA256SUMS.txt` from the release.
2. Optionally verify the ZIP with `shasum -a 256 -c SHA256SUMS.txt` in Terminal.
3. Extract it and drag `MemoLine.app` into Applications.
4. Open MemoLine. If macOS blocks this non-notarized build, use **System Settings → Privacy & Security → Open Anyway** only after confirming it came from this repository.

Restart MemoLine after changing the preferred language in macOS.

## Privacy and attribution

MemoLine runs locally with no account, cloud sync, analytics, screenshot monitoring or clipboard monitoring. It is an independent adaptation of MIT-licensed Tendedero source code and is not an official Tendedero release. See `LICENSE`, `LICENSE-MEMOLINE` and `THIRD_PARTY_NOTICES.md`.
