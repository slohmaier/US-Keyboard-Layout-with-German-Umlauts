# US-Keyboard-Layout-with-German-Umlauts

This project provides keyboardlayouts and instructions to achieve:

 - Deactivate Caps Lock
 - CapsLock + a = ä
 - CapsLock + s = ß
 - CapsLock + e = €
 - CapsLock + u = ü
 - CapsLock + o = ö
 - CapsLock + Shift + a = Ä
 - CapsLock + Shift + u = Ü
 - CapsLock + Shift + o = Ö

On Linux (Wayland) the layout uses **both Alt keys** as the modifier instead of CapsLock, so CapsLock stays free for Orca:

 - Alt + a = ä, Alt + Shift + a = Ä
 - Alt + u = ü, Alt + Shift + u = Ü
 - Alt + o = ö, Alt + Shift + o = Ö
 - Alt + s = ß, Alt + Shift + s = ẞ
 - Alt + e = €

Note: Alt+Tab keeps working, but Alt + a/u/o/s/e now type umlauts instead of triggering menu shortcuts.

## Install Instructions

All OS Instructions depend on you having US keyboard Layout selected.

#### Linux

The recommended way is the install script, which detects your display server and installs the matching configuration:

```bash
./Linux/install.sh
```

It detects the session via `WAYLAND_DISPLAY` (Wayland) or `DISPLAY` (X11):

 - **Wayland:** installs an XKB layout system-wide (needs sudo), removes any stale `~/.config/xkb` copy (which libxkbcommon would otherwise prefer), and registers it in GNOME via `gsettings`. Both Alt keys act as the modifier, leaving CapsLock free for Orca. Log out and back in for it to take effect.
 - **X11:** copies `Linux/Xmodmap` to `~/.Xmodmap` and applies it with `xmodmap`. For autostart, add `xmodmap ~/.Xmodmap` to your session startup.

Manual X11 setup:

 - Copy <code>Linux/Xmodmap</code> to <code>~/.Xmodmap</code>
 - Run <code>xmodmap ~/.Xmodmap</code> (You can add this to e.g. gnome-session-properties)

Note: Xmodmap only works under X11. Under Wayland it has no effect — use the XKB layout instead.

### Windows

#### Alternative a

(Made with Microsoft Keyboard Layout Creator 1.4 https://www.microsoft.com/en-us/download/details.aspx?id=22339 )

 - Extract <code>Windows/US_German_Umlauts.zip</code>
 - Run <code>setup.exe</code>
 - Go to "Control Panel" -> "Change keyboards or input methods"
 - Hit the button "Change keyboards"
 - In "Default input language" choose "English (United States) - US - German Umlauts"
 - Hit "OK" and "OK"
 - Download and install KeyTweak (e.g. from http://www.pcworld.com/product/947513/keytweak.html )
 - Map CapsLock to Right Alt
 - Reboot

#### Alternative b
 - Download and install AutoHotkey v2
 - Copy `Windows/US_German_Umlauts Alt.ahk` to your Startup folder or run `Windows/copy_to_startup.bat`
 - The script uses right Alt (AltGr), does not touch Caps Lock, and also maps Ctrl+M to the Menu key and Ctrl+Alt+Shift+S to PrintScreen
 - After reboot it should work, without reboot just double-click the script file

#### Alternative c (recommended - signed executable, no AutoHotkey needed)

Download and run the signed installer from the releases page:
https://github.com/slohmaier/US-Keyboard-Layout-with-German-Umlauts/releases

Version 2.0.1 installs only the right-Alt/AltGr tool
(`US_German_Umlauts_Alt.exe`) into `%ProgramFiles%\USGermanUmlauts`. It runs
as assistive technology with uiAccess, so it can also type into elevated
windows and UAC prompts. AutoHotkey is **not** required on the target machine.
Autostart at login is enabled by default; uninstalling removes the tool and its
autostart.

Caps Lock is intentionally left untouched because it is the NVDA/JAWS key.
Upgrading from 2.0 removes the old CapsLock-scheme executable and shortcuts.
The standalone `US_German_Umlauts_Alt.exe` is also available as a release asset.


### macOS

(Made with Ukulele http://scripts.sil.org/cms/scripts/page.php?site_id=nrsi&item_id=ukelele)

 - Download <code>U.S. German Umlauts.dmg</code>
 - Copy the keyboard layout to <code>/Library/Keyboard Layouts/</code> (system-wide, recommended) instead of <code>~/Library/Keyboard Layouts/</code>. Installing system-wide allows removing the default US layout.
 - Reboot
 - Go to "System Settings" -> "Keyboard" -> "Input Sources" -> "Edit..."
 - Hit the "+" button
 - Go to Others, select "U.S. German Umlauts" and hit the "Add" button
 - Select "U.S. German Umlauts" and exit System Settings

#### Removing the default US keyboard layout

macOS requires at least one keyboard layout and won't let you remove the last "Latin character" layout via the UI. After adding "U.S. German Umlauts", run the provided script to remove the default US layout:

```bash
./OSX/remove-us-layout.sh
```

The script will show your current layouts, ask for confirmation, and remove the US layout. Restart your Mac afterwards.

#### CapsLock as modifier (optional)

 - Download and install "PCKeyboardHack" (e.g. from https://pqrs.org/macosx/keyremap4macbook/pckeyboardhack.html.en )
 - Start "PCKeyboardHack"
 - Go to section "Caps Lock"
 - Check the checkbox and set keycode (double click the number)
 - Enter 58
