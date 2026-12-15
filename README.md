# Homebrew tap for wallvid

This repo lets you install [**wallvid**](https://github.com/Amith-Abey-Stephen/wallvid) with [Homebrew](https://brew.sh).

**wallvid turns your favourite videos into your Mac's desktop wallpaper.** Pick a folder of videos and it plays them behind your desktop icons. It's free, private, and pauses by itself to save battery.

## Install

Open **Terminal** and paste:

```bash
brew install amith-abey-stephen/tap/wallvid
```

Then type `wallvid` and answer a few simple questions to set up your wallpaper.

Needs macOS 14 (Sonoma) or newer. You don't need Xcode: Homebrew builds wallvid with tools it already installed. That's why installing takes a minute or two.

## Update

```bash
brew upgrade wallvid
```

## Uninstall

```bash
wallvid login off && wallvid stop && brew uninstall wallvid
```

## Help

How to use wallvid, tips and troubleshooting: see the [wallvid README](https://github.com/Amith-Abey-Stephen/wallvid#readme).
Problems or ideas: [open an issue on wallvid](https://github.com/Amith-Abey-Stephen/wallvid/issues).

---

## What's in this repo

| File | What it is |
|---|---|
| `Formula/wallvid.rb` | the recipe Homebrew follows: where to download wallvid, its checksum, and how to build it |

The formula is generated, so don't edit it by hand. For each new wallvid release, run this from the wallvid repo:

```bash
scripts/make-formula.sh <version> > ../homebrew-tap/Formula/wallvid.rb
```

Then commit and push here.
