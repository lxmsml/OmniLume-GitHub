; OmniLume v1.3 安装程序（Lume Desktop 1.1.6 原版界面修复版，Windows 10/11 64 位）
; Inno Setup 6
#define MyAppName "OmniLume"
#define MyAppVersion "1.3"
#define MyAppPublisher "OmniLume"
#define MyAppExeName "LumeShell.exe"
#define FullDir "E:\LumeWin11\release\v1.3-staging\OmniLume-v1.3-Windows\OmniLume-Win10-11完整版"

[Setup]
AppId={{A3E6D7C1-4B52-4F8E-9C1D-6B2A7F0E3D93}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName=OmniLume {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppComments=OmniLume 1.3，基于 Lume Desktop 1.1.6 官方源码的非官方修复构建（11 种语言实时切换、本地节日适配）。
DefaultDirName={commonpf64}\OmniLume
DisableProgramGroupPage=yes
DisableWelcomePage=no
DefaultGroupName=OmniLume
AllowNoIcons=yes
PrivilegesRequired=admin
OutputDir=E:\LumeWin11\release\安装包
OutputBaseFilename=OmniLume-Setup-1.3
SetupIconFile=omnilume.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName}
Compression=lzma2/max
SolidCompression=yes
LZMAUseSeparateProcess=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
ShowLanguageDialog=no
CloseApplications=yes
RestartApplications=no
VersionInfoVersion=1.3.0.0
VersionInfoTextVersion=1.3
VersionInfoProductName={#MyAppName}
VersionInfoDescription=OmniLume 1.3 安装程序
VersionInfoCompany={#MyAppPublisher}
VersionInfoOriginalFileName=OmniLume-Setup-1.3.exe

[Languages]
Name: "chinesesimplified"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"

[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式"; GroupDescription: "附加图标:"

[InstallDelete]
Type: filesandordirs; Name: "{app}\ui"
Type: filesandordirs; Name: "{app}\ui-recovery"
Type: filesandordirs; Name: "{app}\taskbar-runtime"
Type: filesandordirs; Name: "{app}\wallpaper-runtime"
Type: filesandordirs; Name: "{app}\licenses"
Type: filesandordirs; Name: "{app}\Assets"
Type: filesandordirs; Name: "{app}\notification-identity"

[Files]
Source: "{#FullDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\OmniLume"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"
Name: "{group}\使用说明"; Filename: "{app}\使用说明.txt"
Name: "{group}\卸载 OmniLume"; Filename: "{uninstallexe}"
Name: "{autodesktop}\OmniLume"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,OmniLume}"; WorkingDir: "{app}"; Flags: nowait postinstall skipifsilent