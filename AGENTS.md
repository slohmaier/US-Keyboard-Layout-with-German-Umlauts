# AGENTS.md

This file provides guidance to AI coding agents when working with code in this repository.

## Project Overview

This project provides keyboard layout configurations for multiple operating systems to add German umlaut support to US keyboard layouts. The modifier key (right Alt/AltGr on Windows; CapsLock or Alt on legacy/Linux/macOS) combined with letter keys produces German special characters:

| Shortcut | Output |
|----------|--------|
| Modifier + a | ä |
| Modifier + u | ü |
| Modifier + o | ö |
| Modifier + s | ß |
| Modifier + e | € |
| Shift + Modifier + a/u/o | Ä/Ü/Ö |
| Shift + Modifier + s | ẞ |

## Modifier by OS

- **Windows:** right Alt/AltGr only (AutoHotkey v2 script; also shipped as signed uiAccess exe). Caps Lock must remain untouched because it is the NVDA/JAWS key.
- **Linux X11:** CapsLock (Xmodmap, `Mode_switch`)
- **Linux Wayland:** both Alt keys via XKB layout (`ISO_Level3_Shift`), leaving CapsLock free for Orca
- **macOS:** CapsLock (via PCKeyboardHack) or Alt

## File Structure by OS

### Windows (`Windows/`)
- `US_German_Umlauts Alt.ahk` - AutoHotkey v2 script using right Alt/AltGr (`>!a/o/u/s/e` plus Shift variants); does not touch Caps Lock; also includes Ctrl+M for Menu key and Ctrl+Alt+Shift+S for screenshot
- The old CapsLock-scheme `US_German_Umlauts.ahk` was removed in 2.0.1 because it disabled Caps Lock and broke NVDA/JAWS
- `US_German_Umlauts.klc` - Microsoft Keyboard Layout Creator source file
- `US_German_Umlauts.zip` - Compiled keyboard layout installer
- `copy_to_startup.bat` - Copies `US_German_Umlauts Alt.ahk` to the user's Startup folder
- `build/` - Signed-executable tooling (see below)

#### Signed executables (`Windows/build/`)

`build/build.ps1` compiles `US_German_Umlauts Alt.ahk` into
`build/output/US_German_Umlauts_Alt.exe` (version 2.0.1.0). The script is used
**as-is** - the `uiAccess` + version-info Ahk2Exe directives are injected into
a temporary copy, so the repository source stays untouched. Output is unsigned
in `build/output/`; signing is a separate step (no signing material lives in
this repo). `build/installer/US_German_Umlauts.iss` is the Inno Setup script:
it installs only the right-Alt/AltGr tool into `%ProgramFiles%` (required for
uiAccess) with an optional Startup autostart, and removes the old 2.0
CapsLock-scheme exe/shortcuts on upgrade. Rebuild order: `build.ps1` -> sign
exe -> ISCC -> sign installer. Release 2.0.1 uses `gh release create 2.0.1`
with the signed installer and standalone exe as assets (binaries are ignored by
`.gitignore` and never committed).

### Linux (`Linux/`)
- `install.sh` - Install script that detects Wayland vs X11 and installs the matching configuration
- `Xmodmap` - X11 keyboard remapping using Mode_switch (CapsLock) as modifier
- `us_umlauts` - XKB symbols file for the Wayland layout (both Alt keys as `ISO_Level3_Shift`)

### Wayland XKB installation (important)

GNOME/Wayland resolves layout names through the system XKB rules in `/usr/share/X11/xkb/rules/evdev.xml`, and loads the symbols file from `/usr/share/X11/xkb/symbols/`. Installing requires sudo:

1. Copy `Linux/us_umlauts` to `/usr/share/X11/xkb/symbols/us_umlauts`
2. Register the layout in `/usr/share/X11/xkb/rules/evdev.xml` and `evdev.lst`
3. Set it via `gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us_umlauts')]"`

**Gotcha:** libxkbcommon **prefers a per-user copy** at `~/.config/xkb/symbols/us_umlauts` over the system file. A stale/old copy there silently shadows the system-wide layout and breaks it (e.g. the right Alt stops acting as `ISO_Level3_Shift` and becomes plain `Alt_R`). Always remove `~/.config/xkb/symbols/us_umlauts` before installing system-wide.

`install.sh` automates all of this (including removing the stale user file).

### macOS (`OSX/`)
- `US German Umlauts.keylayout` - XML keyboard layout file created with Ukelele
- `U.S. German Umlauts.dmg` - Installable disk image
- `remove-us-layout.sh` - Removes the default US layout after installing

## Key Technical Notes

- The AHK script requires AutoHotkey v2 (`#Requires AutoHotkey v2.0`)
- `US_German_Umlauts Alt.ahk` uses right-Alt hotkeys (`>!a`, `>!o`, `>!u`, `>!s`, `>!e`) and explicit Shift variants (`>!+a`, etc.)
- Never add `SetCapsLockState "AlwaysOff"`, a CapsLock hotkey scheme, or Caps Lock deactivation to the Windows scripts/installer; Caps Lock is the NVDA/JAWS key
- `build/build.ps1` defaults to version `2.0.1`; bump the version in `build.ps1`, `installer/US_German_Umlauts.iss`, and docs together
- Linux Xmodmap uses keycodes 26, 30, 32, 38, 39 for e, u, o, a, s respectively
- Xmodmap only works under X11; under Wayland it has no effect
- The Wayland XKB layout is based on `us(intl)` and maps both the left and right Alt (`<LALT>`, `<RALT>`) to `ISO_Level3_Shift` via `include "level3(ralt_switch)"` and `include "level3(lalt_switch)"`. Alt+Tab still works, but Alt + a/u/o/s/e now type umlauts instead of menu shortcuts.
- XKB keysyms must use their internal names (`adiaeresis`, `udiaeresis`, `odiaeresis`, `ssharp`, `EuroSign`), not literal Unicode characters
- The Alt keys only stay Level3 modifiers if the layout does **not** get `pc`'s `Alt_R`/Mod1 binding; basing on `us(intl)` (which omits `us(basic)`) avoids this
- macOS keylayout uses XML with modifier maps and key actions
- The Xmodmap file must stay idempotent: do not re-add `remove Lock = Caps_Lock`, since `keycode 66 = Mode_switch` already removes CapsLock from the lock modifier
