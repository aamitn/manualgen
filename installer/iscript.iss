; Sticker Generator Installer Script

[Setup]
AppName=Manual Generator
AppVersion=0.7
DefaultDirName={pf}\Manual Generator
DefaultGroupName=Manual Generator
UninstallDisplayIcon={app}\mgen.exe
OutputDir=output
OutputBaseFilename=ManualGeneratorSetup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64

; Custom wizard images
WizardSmallImageFile=logo.bmp    


; Use the main app icon (from project root)
SetupIconFile="..\icon.ico"

[Files]
; main app executable
Source: "..\dist\mgen.exe"; DestDir: "{app}"; Flags: ignoreversion

; template docx (copied to app dir)
Source: "..\template.docx"; DestDir: "{app}"; Flags: ignoreversion

; app icon for shortcuts
Source: "..\icon.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
; Start Menu shortcut
Name: "{group}\Manual Generator"; Filename: "{app}\mgen.exe"; IconFilename: "{app}\icon.ico"

; Desktop shortcut
Name: "{commondesktop}\Manual Generator"; Filename: "{app}\mgen.exe"; IconFilename: "{app}\icon.ico"; Tasks: desktopicon

[Tasks]
; Optional desktop shortcut
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
; Option to launch app after installation
Filename: "{app}\mgen.exe"; Description: "Launch Manual Generator"; Flags: nowait postinstall skipifsilent shellexec