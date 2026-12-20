# TASKS

## Done

- Windows signed-executable tooling in `Windows/build/`:
  - `build.ps1` compiles `Windows/US_German_Umlauts Alt.ahk` into
    `US_German_Umlauts_Alt.exe` with a `uiAccess="true"` manifest, using
    Ahk2Exe + the installed AutoHotkey v2 base.
  - `installer/US_German_Umlauts.iss` (Inno Setup, AppId
    `{E9C92901-54B7-4E43-80AC-E3CA3D8EAC56}`): installs only the right-Alt/AltGr
    tool into `%ProgramFiles%\USGermanUmlauts`, Start-menu shortcut, optional
    autostart; removes old 2.0 CapsLock-scheme exe/shortcuts on upgrade.
- Release 2.0.1: removed CapsLock scheme and Caps Lock deactivation; rebuilt and
  signed `US_German_Umlauts_Alt.exe` and `US_German_Umlauts-Setup-2.0.1.exe`;
  published as GitHub release assets.
- Removed `Windows/US_German_Umlauts.ahk` (used `SetCapsLockState "AlwaysOff"`,
  broke NVDA/JAWS).

## Open / follow-up

- Verify the 2.0.1 installer upgrade and autostart/uninstall on a clean machine.
- Optional: no automated release pipeline yet - build, sign, ISCC, sign,
  `gh release create` are manual.
- Keep `Windows/build/build.ps1` and the installer in sync when the `.ahk`
  script changes.
