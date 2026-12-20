; Inno Setup script for the Windows tool of
; "US Keyboard Layout with German Umlauts".
;
; Installs only the right-Alt/AltGr scheme. Caps Lock is intentionally left
; untouched (NVDA/JAWS key). Upgrading from 2.0 removes the old CapsLock-scheme
; executable and shortcuts.
;
; Installs into %ProgramFiles% (required for uiAccess to take effect at launch),
; so the installer needs admin rights. Autostart is an all-users Startup-folder
; shortcut, launched by Explorer via ShellExecute; Inno removes it on uninstall
; automatically.
;
; Signing is done outside this script (project code-signing cert) - no signing
; material lives in this repo. Build the exe first (build.ps1), sign it, then
; compile this installer, then sign the installer.

#define AppName "US German Umlauts"
#define AppVersion "2.0.1"
#define AppPublisher "Stefan Lohmaier"

[Setup]
AppId={{E9C92901-54B7-4E43-80AC-E3CA3D8EAC56}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\USGermanUmlauts
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
UninstallDisplayName={#AppName}
OutputDir=output
OutputBaseFilename=US_German_Umlauts-Setup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "german"; MessagesFile: "compiler:Languages\German.isl"

[Tasks]
Name: "autostart"; Description: "Start automatically at login"; GroupDescription: "Startup:"; Flags: checkedonce

[InstallDelete]
Type: files; Name: "{app}\US_German_Umlauts.exe"
Type: files; Name: "{group}\US German Umlauts (CapsLock).lnk"
Type: files; Name: "{commonstartup}\US German Umlauts (CapsLock).lnk"

[Files]
Source: "..\output\US_German_Umlauts_Alt.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\US German Umlauts (Alt)"; Filename: "{app}\US_German_Umlauts_Alt.exe"
Name: "{group}\Uninstall {#AppName}"; Filename: "{uninstallexe}"
; Autostart shortcut only. Explorer launches Startup shortcuts via ShellExecute,
; the only way Windows starts a uiAccess exe. Inno removes it on uninstall.
Name: "{commonstartup}\US German Umlauts (Alt)"; Filename: "{app}\US_German_Umlauts_Alt.exe"; Tasks: autostart

[Run]
; shellexec is mandatory: a uiAccess exe cannot be started via CreateProcess (WinError 740).
Filename: "{app}\US_German_Umlauts_Alt.exe"; Description: "Start US German Umlauts (Alt/AltGr) now"; Flags: nowait postinstall skipifsilent shellexec
