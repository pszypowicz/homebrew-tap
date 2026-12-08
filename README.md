# Homebrew Tap

Personal Homebrew tap for [pszypowicz](https://github.com/pszypowicz).

## Install

```bash
brew tap pszypowicz/tap
```

## Formulae

| Formula               | Description                                                                |
| --------------------- | -------------------------------------------------------------------------- |
| `afm-summarize`       | Summarize stdin into one sentence with Apple's on-device Foundation Models |
| `sketchybar-personal` | SketchyBar with the macOS 27 auto-hidden menu bar click fix                |
| `tmux-gestures`       | tmux fork with trackpad gesture reporting (DEC 2035)                       |

### afm-summarize

```bash
brew install pszypowicz/tap/afm-summarize
```

Requires macOS 26 (Tahoe) or later on Apple Silicon with Apple Intelligence enabled.

### sketchybar-personal

```bash
brew install pszypowicz/tap/sketchybar-personal
brew services start sketchybar-personal
```

SketchyBar built from upstream master plus upstream PR #892, which fixes clicks on the bar while the macOS 27 auto-hidden menu bar is hidden. It stays until upstream releases that fix. Conflicts with the upstream `felixkratz/formulae/sketchybar` formula - uninstall that first. The binary is still called `sketchybar`.

### tmux-gestures

```bash
brew install pszypowicz/tap/tmux-gestures
```

Decodes the gesture escape sequences sent by `ghostty-personal` into keys you can bind, such as `Swipe2Left` and `PinchIn`. Conflicts with the `tmux` formula - uninstall that first.

## Casks

| Cask               | Description                                                                              |
| ------------------ | ---------------------------------------------------------------------------------------- |
| `aerospace-bsp`    | AeroSpace window manager (BSP fork) with normalization, resize, and stuck-window fixes   |
| `bright-sync`      | Mirrors built-in display brightness to external displays over DDC/CI                     |
| `cyclist`          | Text-only Cmd+Tab app switcher with instant Space navigation                             |
| `ghostty-gestures` | Ghostty terminal fork with configurable trackpad gestures (pinch, two-finger double-tap) |
| `ghostty-personal` | Ghostty terminal fork with trackpad gestures and gesture reporting (DEC 2035)            |
| `micguard`         | Prevents Bluetooth devices from hijacking the default macOS microphone                   |
| `micguard@beta`    | MicGuard release candidates                                                              |
| `optiprime`        | Terminal UI for keeping a directory of Azure DevOps repositories in sync                 |
| `pager`            | Click-to-focus, self-clearing notifications for tmux                                     |
| `sequester`        | Secure Enclave SSH agent                                                                 |

### aerospace-bsp

```bash
brew install --cask aerospace-bsp
```

Conflicts with the upstream `nikitabobko/tap/aerospace` cask - uninstall that first.

### bright-sync

```bash
brew install --cask bright-sync
```

Requires macOS 26 (Tahoe) or later on Apple Silicon. Also installs the `brightsync` command-line tool.

### cyclist

```bash
brew install --cask cyclist
```

### ghostty-gestures

```bash
brew install --cask ghostty-gestures
```

Ghostty fork with config-driven trackpad gestures. Conflicts with the official `ghostty` and `ghostty@tip` casks - uninstall those first. Ad-hoc signed, so it ships with auto-update disabled.

### ghostty-personal

```bash
brew install --cask ghostty-personal
```

Ghostty fork with config-driven trackpad gestures (pinch, two-finger double-tap, swipes) and gesture reporting, which `tmux-gestures` turns into bindable keys. Conflicts with the official `ghostty` and `ghostty@tip` casks and with `ghostty-gestures`, because they all install `Ghostty.app` - uninstall those first. The in-app updater is compiled out, so updates come through `brew upgrade`.

### micguard

```bash
brew install --cask micguard
```

Release candidates ship as `micguard@beta`. It moves only when a release candidate comes out, so switch back to `micguard` once that release ships as stable. It conflicts with `micguard`, because both install `MicGuard.app`, so uninstall one before installing the other. Settings carry over between the two.

`micguard` was called `mic-guard`. The `brew update` that brings the rename moves an existing install over if Homebrew trusts the new name, through `brew trust pszypowicz/tap` or per cask. If you trusted only the `mic-guard` cask, trust the new name and migrate:

```bash
brew trust --cask pszypowicz/tap/micguard
brew migrate --cask mic-guard
```

### optiprime

```bash
brew install --cask optiprime
```

Prebuilt for macOS and Linux on both arm64 and amd64. The binary is not notarized, so the cask removes the macOS quarantine flag after install.

`optiprime` used to be a formula. The `brew update` that brings the cask moves an existing formula install over if Homebrew trusts the cask, through `brew trust pszypowicz/tap` or per cask. If it doesn't, trust the cask and switch by hand:

```bash
brew trust --cask pszypowicz/tap/optiprime
brew uninstall --formula optiprime
brew install --cask optiprime
```

### pager

```bash
brew install --cask pager
```

Also installs the `pager` command-line tool.

### sequester

```bash
brew install --cask sequester
```

Requires macOS 26 (Tahoe) or later. Also installs the `sequester` command-line tool.

## Development

Local commits and CI run the same checks through [pre-commit](https://pre-commit.com): `scripts/check-tap-syntax.sh` lints the working tree with `brew style`, `brew readall`, and `brew audit` (the `brew test-bot --only-tap-syntax` set). To catch failures before they are committed:

```bash
brew install pre-commit
pre-commit install
```
