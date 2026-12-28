; OmniLume v1.4.7 多系统智能安装程序（Windows 7 兼容版 / Windows 10 & 11 完整版）
; Win10/11 基于官方 Lume Desktop 1.1.6（含 v1.3 多语言/节日修复 + v1.4 优化 + v1.4.5 修复 + v1.4.7 资源优化）
; Win7 兼容版基于官方 Lume Desktop 1.1.7（含 Win7 根因回退 + v1.4 优化 + v1.4.5 修复 + v1.4.7 资源优化）
; Inno Setup 6.7.4
#define MyAppName "OmniLume 多系统安装版"
#define MyAppVersion "1.4.7"
#define MyAppPublisher "OmniLume"
#define MyAppExeName "LumeShell.exe"
#define Win7Dir "E:\LumeWin11\release\v1.4.7-staging\OmniLume-v1.4.7-Windows\OmniLume-Win7兼容版"
#define FullDir "E:\LumeWin11\release\v1.4.7-staging\OmniLume-v1.4.7-Windows\OmniLume-Win10-11完整版"

[Setup]
AppId={{7C1A5E3B-2F64-4D2E-9B8A-5E7F1C3D9A42}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName=OmniLume {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppComments=OmniLume 1.4.7，基于 Lume Desktop（Win10/11 为 1.1.6 派生，Win7 兼容版为 1.1.7 派生）的非官方开源衍生构建。自动检测 Windows 版本：Windows 7 安装兼容版，Windows 10/11 安装完整版。
DefaultDirName={commonpf64}\OmniLume
DisableProgramGroupPage=yes
DisableWelcomePage=yes
DefaultGroupName=OmniLume
AllowNoIcons=yes
PrivilegesRequired=admin
OutputDir=E:\LumeWin11\release\安装包
OutputBaseFilename=OmniLume-Setup-1.4.7
SetupIconFile=omnilume.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName}
Compression=lzma2/max
SolidCompression=yes
LZMAUseSeparateProcess=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=6.1sp1
ShowLanguageDialog=no
CloseApplications=yes
RestartApplications=no
VersionInfoVersion=1.4.7.0
VersionInfoTextVersion=1.4.7 MultiOS
VersionInfoProductName={#MyAppName}
VersionInfoDescription={#MyAppName} 安装程序
VersionInfoCompany={#MyAppPublisher}
VersionInfoOriginalFileName=OmniLume-Setup-1.4.7.exe

[Languages]
Name: "chinesesimplified"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"

[InstallDelete]
Type: filesandordirs; Name: "{app}\ui"
Type: filesandordirs; Name: "{app}\ui-recovery"
Type: filesandordirs; Name: "{app}\taskbar-runtime"
Type: filesandordirs; Name: "{app}\wallpaper-runtime"
Type: filesandordirs; Name: "{app}\licenses"
Type: filesandordirs; Name: "{app}\Assets"
Type: filesandordirs; Name: "{app}\notification-identity"

[Files]
Source: "{#Win7Dir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs; Check: IsWin7Target
Source: "{#FullDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs; Check: IsFullTarget

[Icons]
Name: "{group}\OmniLume"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"; Check: IsFullTarget
Name: "{group}\OmniLume（Win7 兼容版）"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"; Check: IsWin7Target
Name: "{group}\使用说明"; Filename: "{app}\使用说明.txt"
Name: "{group}\卸载 OmniLume"; Filename: "{uninstallexe}"
Name: "{autodesktop}\OmniLume"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"; Check: IsFullTarget
Name: "{autodesktop}\OmniLume（Win7 兼容版）"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"; Check: IsWin7Target

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,OmniLume}"; WorkingDir: "{app}"; Flags: nowait postinstall skipifsilent

[Code]
var
  gOSKind: Integer; { 1=Win7, 2=Win10, 3=Win11 }

function ForceOSParam(): Integer;
var
  s: String;
begin
  Result := 0;
  s := Lowercase(ExpandConstant('{param:FORCEOS|}'));
  if s = 'win7' then
    Result := 1
  else if s = 'win10' then
    Result := 2
  else if s = 'win11' then
    Result := 3;
end;

function DetectOSKind(): Integer;
var
  v: TWindowsVersion;
begin
  Result := 0;
  GetWindowsVersionEx(v);
  if (v.Major = 6) and (v.Minor = 1) then
    Result := 1
  else if (v.Major = 10) and (v.Minor = 0) then
  begin
    if v.Build >= 22000 then
      Result := 3
    else
      Result := 2;
  end;
end;

function OSVersionLabel(): String;
var
  v: TWindowsVersion;
begin
  GetWindowsVersionEx(v);
  if gOSKind = 1 then
    Result := 'Windows 7 SP1（版本 6.1.' + IntToStr(v.Build) + '）'
  else if gOSKind = 2 then
    Result := 'Windows 10（版本 10.0.' + IntToStr(v.Build) + '）'
  else if gOSKind = 3 then
    Result := 'Windows 11（版本 10.0.' + IntToStr(v.Build) + '）'
  else
    Result := IntToStr(v.Major) + '.' + IntToStr(v.Minor) + '.' + IntToStr(v.Build);
end;

function IsWin7Target(): Boolean;
begin
  Result := gOSKind = 1;
end;

function IsFullTarget(): Boolean;
begin
  Result := (gOSKind = 2) or (gOSKind = 3);
end;

function IsWebView2Installed(): Boolean;
var
  pv: String;
begin
  Result := False;
  if RegQueryStringValue(HKCU, 'SOFTWARE\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'pv', pv) and (pv <> '') and (pv <> '0.0.0.0') then
    Result := True
  else if RegQueryStringValue(HKLM32, 'SOFTWARE\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'pv', pv) and (pv <> '') and (pv <> '0.0.0.0') then
    Result := True
  else if RegQueryStringValue(HKLM64, 'SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'pv', pv) and (pv <> '') and (pv <> '0.0.0.0') then
    Result := True;
end;

function WebViewStatusWin7(): String;
begin
  if IsWebView2Installed() then
    Result := '已检测到 WebView2'
  else
    Result := '未检测到 WebView2，请安装 109 版后再运行 OmniLume';
end;

function WebViewStatusModern(): String;
begin
  if IsWebView2Installed() then
    Result := '已检测到'
  else
    Result := '未检测到（Windows 10/11 通常自带，缺失请自行安装）';
end;

function InitializeSetup(): Boolean;
var
  f: Integer;
begin
  f := ForceOSParam();
  if f > 0 then
    gOSKind := f
  else
    gOSKind := DetectOSKind();
  if gOSKind = 0 then
  begin
    MsgBox('当前系统版本不在支持范围内。' + #13#10 + '本安装程序仅支持 64 位 Windows 7 SP1、Windows 10 和 Windows 11。', mbCriticalError, MB_OK);
    Result := False;
    Exit;
  end;
  Result := True;
end;

procedure InitializeWizard();
var
  Page: TOutputMsgWizardPage;
begin
  if gOSKind = 1 then
  begin
    Page := CreateOutputMsgPage(wpWelcome,
      '系统版本检测',
      '安装程序已检测当前 Windows 版本',
      '检测到当前系统：' + OSVersionLabel() + #13#10#13#10 +
      '你的系统版本过旧，将安装【Windows 7 兼容版 OmniLume 1.4.7】。' + #13#10 +
      'Windows 7 缺少新版系统接口，部分功能会降级或不可用。' + #13#10 +
      '本分支基于官方 Lume Desktop 1.1.7 源码与 Win7 兼容改造，保留 11 种界面语言与可用功能；' + #13#10 +
      'v1.4 已将缺 KB2533623 时的 DLL 加载回退、45 秒首次启动等待和后台内存/CPU 优化做到公开版本中。' + #13#10#13#10 +
      '点击“下一步”查看本系统下可用与不可用的功能须知。');
    CreateOutputMsgPage(Page.ID,
      '安装前须知',
      'Windows 7 兼容版：可用与不可用功能',
      '【Windows 7 兼容版 · 功能须知】' + #13#10#13#10 +
      '✔ 可用 / 保留：' + #13#10 +
      '• 桌面挂件、Dock、启动台、灵动岛、桌面图标整理' + #13#10 +
      '• 时钟、日历、待办、倒数日、天气、便签' + #13#10 +
      '• 动态/静态壁纸（mpv 运行时）、最小化动画' + #13#10 +
      '• 大部分界面与基础交互（支持简体中文、繁體中文、English、日本語、한국어、Deutsch、Français、Español、Português、Русский、Italiano 等 11 种界面）' + #13#10 +
      '• v1.4 根因修复：未安装 KB2533623 的 Win7 SP1 不再报 WebView2Loader.dll 加载错误 0x80070057' + #13#10 +
      '• v1.4 优化：WebView2 后台降耗参数、空闲内存回收、外部音乐轮询降频（不降低卡片/动画交互优先级）' + #13#10 +
      '• v1.4.5 修复：灵动岛点击唤起；图标隐藏开关立即隐藏/恢复与恢复按钮；窗口按钮方块、音乐页宿主、WinHTTP 兼容' + #13#10 +
      '• v1.4.7 资源优化：WebView2 低端内存模式 + 软件 GPU 合成（主界面私有提交约降 100MB）；托盘待机 15 秒后回收工作集（约 136MB→10MB），后台每 60 秒回收' + #13#10 +
      '✘ 不可用 / 降级：' + #13#10 +
      '• 液态玻璃材质：降级为透明/纯色回退（Win7 没有 DirectComposition 与 WinRT 捕获）' + #13#10 +
      '• 音乐入口已回补，但随包 Folia/Node 音乐运行时面向新版 Windows，Win7 下可能无法播放（汽水音乐回退逻辑已同步到 Win7 源码）' + #13#10 +
      '• 通知卡片、SMTC 媒体联动、控制中心蓝牙/Wi-Fi 开关、截图权限：不可用或自动降级' + #13#10 +
      '• Windows 11 原生透明任务栏核心：不包含（Win7 无法使用）' + #13#10 +
      '• 仅系统级 DPI 缩放，高分屏/多屏可能发虚' + #13#10#13#10 +
      '! 运行要求：' + #13#10 +
      '• 64 位 Windows 7 SP1' + #13#10 +
      '• 需要 WebView2 Runtime 109 版（最后一个支持 Win7 的版本）' + #13#10 +
      '  当前状态：' + WebViewStatusWin7() + #13#10 +
      '• v1.4/v1.4.5 的 Win7 修复不要求先安装 KB2533623；但仍建议安装 WebView2 109 及系统常规更新');
  end
  else if gOSKind = 2 then
  begin
    Page := CreateOutputMsgPage(wpWelcome,
      '系统版本检测',
      '安装程序已检测当前 Windows 版本',
      '检测到当前系统：' + OSVersionLabel() + #13#10#13#10 +
      '当前系统版本为 Windows 10，可以安装【完整版 OmniLume 1.4.7】。' + #13#10 +
      '将安装基于官方 Lume Desktop 1.1.6 完整源码的 v1.4.7 完整版（含 v1.3 的 11 种语言实时切换与当地节日适配、v1.4 内存/CPU 优化、v1.4.5 灵动岛与图标隐藏修复，以及 v1.4.7 WebView2 与托盘待机资源优化），与 Win11 使用同一套完整文件。' + #13#10#13#10 +
      '点击“下一步”查看本系统下可用与不可用的功能须知。');
    CreateOutputMsgPage(Page.ID,
      '安装前须知',
      'Windows 10 完整版：可用与不可用功能',
      '【Windows 10 完整版 · 功能须知】' + #13#10#13#10 +
      '✔ 可用：' + #13#10 +
      '• 完整 OmniLume 1.4.7（官方 Lume Desktop 1.1.6 基线 + v1.3 修复 + v1.4 优化）：桌面挂件、Dock、启动台、灵动岛、桌面图标整理' + #13#10 +
      '• 时钟、日历、待办、倒数日、天气、便签' + #13#10 +
      '• 动态/静态壁纸（mpv 运行时）、最小化动画' + #13#10 +
      '• 桌面音乐组件（控制 Windows 当前媒体会话）、通知与 SMTC 媒体联动（建议 19041 及以上）' + #13#10 +
      '• 控制中心蓝牙/Wi-Fi 开关、截图权限' + #13#10 +
      '• 11 种语言实时切换与当地节日适配（v1.3）：简体中文、繁體中文、English、日本語、한국어、Deutsch、Français、Español、Português、Русский、Italiano' + #13#10 +
      '• v1.4 内存/CPU 优化：WebView2 后台降耗参数、空闲工作集回收、外部音乐轮询降频（保留卡片与动画流畅度）' + #13#10 +
      '• v1.4.5 修复：灵动岛顶部边缘点击即可唤起；图标隐藏开关立即隐藏/恢复，详情页新增“立即隐藏桌面图标/恢复桌面图标”按钮，重启 Lume 自动恢复桌面图标' + #13#10 +
      '• v1.4.7 资源优化：WebView2 低端内存模式 + 软件 GPU 合成（主界面私有提交约降 100MB）；托盘待机 15 秒后回收工作集（约 136MB→10MB），后台每 60 秒回收' + #13#10 +
      '△ 差异 / 注意：' + #13#10 +
      '• 液态玻璃：Windows 10 无法复现真实玻璃效果，按官方设计自动回退为透明/着色渲染（已在本机 Win10 实测可正常启动）' + #13#10 +
      '• 透明任务栏：Win10 使用经典着色模式（classic accent），不使用 Win11 原生任务栏核心' + #13#10 +
      '• Win10 的窗口捕获可能带系统通知边框，玻璃边缘细节与 Win11 略有不同' + #13#10 +
      '• 低于内部版本 19041 时，外部通知身份不可用，通知/媒体卡片会受限' + #13#10 +
      '• WebView2 Runtime：' + WebViewStatusModern());
  end
  else
  begin
    Page := CreateOutputMsgPage(wpWelcome,
      '系统版本检测',
      '安装程序已检测当前 Windows 版本',
      '检测到当前系统：' + OSVersionLabel() + #13#10#13#10 +
      '当前系统版本为 Windows 11，可以安装【完整版 OmniLume 1.4.7】。' + #13#10 +
      '将安装基于官方 Lume Desktop 1.1.6 完整源码的 v1.4.7 完整版，保留全部组件，并包含 v1.3 多语言/节日修复、v1.4/v1.4.5 修复与 v1.4.7 资源优化。' + #13#10#13#10 +
      '点击“下一步”查看本系统下可用与不可用的功能须知。');
    CreateOutputMsgPage(Page.ID,
      '安装前须知',
      'Windows 11 完整版：可用与不可用功能',
      '【Windows 11 完整版 · 功能须知】' + #13#10#13#10 +
      '✔ 可用（完整功能）：' + #13#10 +
      '• 真实液态玻璃材质（LumeGlass.dll）、桌面挂件、Dock、启动台、灵动岛、桌面图标整理' + #13#10 +
      '• 时钟、日历、待办、倒数日、天气、便签' + #13#10 +
      '• 动态/静态壁纸（mpv 运行时）、最小化动画' + #13#10 +
      '• 桌面音乐组件（控制 Windows 当前媒体会话）、通知与 SMTC 媒体联动' + #13#10 +
      '• 控制中心蓝牙/Wi-Fi 开关、截图权限' + #13#10 +
      '• Windows 11 原生透明任务栏核心（taskbar-runtime）' + #13#10 +
      '• 11 种语言实时切换与当地节日适配（v1.3）：简体中文、繁體中文、English、日本語、한국어、Deutsch、Français、Español、Português、Русский、Italiano' + #13#10 +
      '• v1.4 内存/CPU 优化：WebView2 后台降耗参数、空闲工作集回收、外部音乐轮询降频（保留卡片与动画流畅度）' + #13#10 +
      '• v1.4.5 修复：灵动岛顶部边缘点击即可唤起；图标隐藏开关立即隐藏/恢复，详情页新增“立即隐藏桌面图标/恢复桌面图标”按钮，重启 Lume 自动恢复桌面图标' + #13#10 +
      '• v1.4.7 资源优化：WebView2 低端内存模式 + 软件 GPU 合成（主界面私有提交约降 100MB）；托盘待机 15 秒后回收工作集（约 136MB→10MB），后台每 60 秒回收' + #13#10 +
      '! 注意：' + #13#10 +
      '• 个性化液态玻璃材质需要 Windows 11 25H2 及更高版本（官方限制）；较低版本仍可使用完整程序与基础材质' + #13#10 +
      '• 启用透明任务栏时，OmniLume 会按需使用 Microsoft.VCLibs.140.00 与 Microsoft.UI.Xaml.2.8 框架' + #13#10 +
      '• WebView2 Runtime：' + WebViewStatusModern());
  end;
end;