; ============================================================
;  Inno Setup Script
; ============================================================

#define AppName      "Automated IFMIS Voucher Downloader"
#define AppVersion   "3.7a"
#define AppPublisher "AG (A&E) MP, Gwalior"
#define AppURL       "https://agmp.nic.in"
#define AppExeName   "3.7a.exe"

[Setup]
AppId={{cffc93b8-6d2c-44de-84eb-729c8dcce666}}        ; Generate one at https://www.guidgenerator.com/
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}
AppUpdatesURL={#AppURL}

; ---- No admin rights needed ----
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog

; Default install location: C:\Users\<user>\AppData\Local\<AppName>  (always writable)
DefaultDirName={localappdata}\{#AppName}
DefaultGroupName={#AppName}
AllowNoIcons=yes

; Uncomment to use a custom installer icon:
; SetupIconFile=YOUR_ICON.ico

OutputDir=Output
OutputBaseFilename={#AppName}_v{#AppVersion}_Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; Main executable
Source: "dist\3.7a.exe"; DestDir: "{app}"; Flags: ignoreversion

; _internal folder (Python dependencies bundled by PyInstaller)
Source: "dist\_internal\*"; DestDir: "{app}\_internal"; Flags: ignoreversion recursesubdirs createallsubdirs

; pw-browsers folder (Playwright browsers)
Source: "dist\pw-browsers\*"; DestDir: "{app}\pw-browsers"; Flags: ignoreversion recursesubdirs createallsubdirs

[Dirs]
; Create USER_DATA folder on the Desktop
Name: "{userdesktop}\USER_DATA"; Flags: uninsneveruninstall

[Icons]
Name: "{group}\{#AppName}";              Filename: "{app}\{#AppExeName}"
Name: "{group}\Uninstall {#AppName}";    Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}";        Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(AppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
