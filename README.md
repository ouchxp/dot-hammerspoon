# My Hammerspoon dot files

Personal [Hammerspoon](https://www.hammerspoon.org) config for macOS.

## Install

```sh
git clone https://github.com/ouchxp/dot-hammerspoon.git ~/.hammerspoon
```

Start Hammerspoon and allow it under System Settings > Privacy & Security > Accessibility. The config reloads by itself when a `.lua` file changes.

## Modules

`init.lua` loads the modules. Comment or uncomment a `require` line to turn one off or on.

| File | Status | What it does |
| --- | --- | --- |
| `caffeine.lua` | On | Menu bar icon that keeps the Mac awake |
| `dock.lua` | On | Keeps the Dock on the primary screen |
| `ime.lua` | On | Switches to the ABC input source when a listed app gets focus |
| `shortcut.lua` | On | Opens apps with `alt` + a number |
| `utils.lua` | On | Helpers for config reload and on-screen messages |
| `window.lua` | Off | Moves and resizes windows. Replaced by [Rectangle](https://rectangleapp.com) |
| `screenpipe.lua` | Off | Menu bar control for [screenpipe](https://github.com/screenpipe/screenpipe) recording |
| `volume.lua` | Off | Mutes the built-in speakers when an audio device is connected or removed |

`init.lua` also installs the `hs` command line tool in `/opt/homebrew`.

### Caffeine

Click the menu bar icon to turn it on or off. The choice is kept after a config reload or a restart.

While it is on:

- The displays and the Mac do not go to sleep when idle.
- Closing the lid turns the displays off, including external monitors. On AC power the Mac keeps running.
- On battery with no external monitor, closing the lid still puts the Mac to sleep.

### Input source

Add an app to the `app2Ime` table in `ime.lua` to switch to ABC when that app gets focus. Apps that are not listed keep the current input source.

`ctrl+cmd+.` shows the name of the focused app and the current input source ID.

Use the macOS shortcut (`ctrl+space`) to switch input sources by hand. Switching to Pinyin from Hammerspoon can change the menu bar icon while the app still types English.

### App shortcuts

| Keys | App |
| --- | --- |
| `alt+1` | Rex |
| `alt+2` | Slack |
| `alt+3` | Visual Studio Code |
| `alt+4` | Firefox |
| `alt+5` | Google Chrome |

### Window management (off)

Quit Rectangle before turning this on, because both use many of the same keys.

| Keys | Action |
| --- | --- |
| `cmd+alt+left` / `right` | Left or right half |
| `ctrl+cmd+alt+up` / `down` | Top or bottom half |
| `cmd+alt+1` | Top left corner, press again for bottom right |
| `cmd+alt+2` | Top right corner, press again for bottom left |
| `ctrl+cmd+alt+left` / `right` | Previous or next monitor, ordered left to right |
| `cmd+alt+f` | Maximize |
| `cmd+alt+c` | Center |
| `cmd+alt+n` | Show window hints |
