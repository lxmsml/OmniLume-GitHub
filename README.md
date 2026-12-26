# OmniLume — Windows 7 兼容移植与多系统桌面美化套件

> 非官方项目。本项目与 Lume Desktop、Lume Personal Preview 的作者及官方没有任何关系，不代表官方发布。
> 发布名称使用 **OmniLume**：保留 LUME 四个字母并加前缀；Lume 名称仅用于说明上游出处，原始名称、标志和图标权利归原作者所有。
> 本项目按 GNU AGPL-3.0 发布，完整许可见 `LICENSE`。

OmniLume 把壁纸、Dock、灵动岛、桌面组件、音乐卡片等桌面美化能力整合到同一套安装包中，并基于 Lume Desktop 1.1.6 提供 Windows 7 SP1 64 位兼容版本。

## 支持系统

- **Windows 7 SP1 64 位**：安装 Win7 兼容版；需要支持 Win7 的 WebView2 Runtime 109 版。
- **Windows 10 / 11 64 位**：安装基于官方 Lume Desktop 1.1.6 的完整版；建议 Windows 10 2004（19041）及以上。

## v1.0.0 发布文件

- `OmniLume-Setup.exe`：多系统智能安装包，自动检测 Win7 / Win10 / Win11。
- `OmniLume-Win7-Setup.exe`：Windows 7 兼容版独立安装包。
- 上述文件放在 GitHub Releases，不提交到普通 Git 历史。

安装程序图标、安装后的程序/快捷方式图标均已替换为 OmniLume 自制的蓝紫液态玻璃图标。为保证兼容性，程序内部仍使用上游文件名（如 `LumeShell.exe`）。

## 版本与限制

- Win10/11 完整版的 `LumeShell.exe`、`LumeLauncher.exe`、`LumeMusicHost.exe`、`LumeIconHost.exe`、`music-runtime/`、`ui/` 等文件全部对应 **Lume Desktop 1.1.6**，不再混用 1.1.5.7 的运行文件。
- Win7 兼容版的启动器、音乐宿主与 `music-runtime/` 也已统一为 1.1.6；`LumeGlass.dll` 在 Win7 下为透明/纯色回退桩，不提供原版液态玻璃效果。
- Win7 下 WinRT 通知、SMTC 媒体卡片、控制中心蓝牙/Wi-Fi 开关、截图权限等接口不可用或自动降级；不包含仅支持 Win11 的透明任务栏核心。
- Electron 音乐运行时（music-runtime）在 Win7 上仍可能受系统兼容性限制。
- 仅支持 64 位系统；Win7 仅系统级 DPI 缩放，高分屏/多屏可能发虚。
- 尚未在真实 Windows 7 实机上完成全面验收；不提供任何明示或默示担保。

## 仓库结构

| 路径 | 说明 |
|---|---|
| `src/` | 原版 Lume Desktop 1.1.6 源码快照（commit `a38f30bf86b495d70ab45ba488acd088090ac44e`） |
| `patches/win7-compat.patch` | 在 `src/` 上应用的 Windows 7 兼容移植补丁 |
| `installer/` | Inno Setup 安装脚本、OmniLume 图标、Assets 与 `apply-branding.ps1` |
| `release-assets/` | 已构建的 Release 附件与 `SHA256SUMS.txt`（大文件不进入 Git） |
| `docs/` | 安装包说明、Win7 移植说明、发布说明 |
| `LICENSE` / `THIRD-PARTY.md` | AGPL-3.0 许可证与第三方组件说明 |
| `SOURCE-REVISION.txt` | 上游源码版本与提交号 |
| `RELEASE_NOTES.md` | 当前 Release 说明 |
| `BUILDING.md` | 源码构建、应用补丁与图标替换说明 |

## 构建方式

### Win10/11 完整版

1. 使用 `src/` 中的 Lume Desktop 1.1.6 源码，按 `BUILDING.md` 构建，或直接取官方 v1.1.6 发布文件。
2. 将运行目录放入安装脚本使用的完整版目录。
3. 运行 `installer/apply-branding.ps1`，为程序写入 OmniLume 图标和版本信息。
4. 用 Inno Setup 6 编译 `installer/lume-multios.iss`。

### Win7 兼容版

1. 在干净工作区对 `src/` 应用补丁：`git apply patches/win7-compat.patch`。
2. 按 `BUILDING.md` 配置并编译。
3. 将官方 1.1.6 的 `music-runtime/` 与 `music-runtime.json` 放入运行目录，再运行 `apply-branding.ps1`。
4. 运行 `installer/lume-win7.iss` 或在多系统安装脚本中自动进入 Win7 分支。

## 出处与许可

- **原版项目：Lume Desktop**（作者 HloongDev，<https://github.com/HloongDev/Lumedesktop>）
  - 源码快照：1.1.6，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`
- **主要参考的社区修改版：Lume Personal Preview（Lume Desktop 社区修改版 V7，版本 1.1.5.7）**（作者 C666249，<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上主要借鉴了 Lume Personal Preview；Win10/11 完整版已改用官方 Lume Desktop 1.1.6 文件并移除混用的 1.1.5.7 运行文件。
- 第三方组件许可见 `THIRD-PARTY.md` 与 `src/licenses/`，界面与运行时中的 `NOTICE` / `SOURCES` 文件随安装包一并保留。
- 原项目按 AGPL-3.0 第 7 条保留商标条款：授权不包括使用 “Lume” 名称、标志和图标的权利。本项目使用自己的发布名称 **OmniLume** 与自绘图标；Lume 仅出现在出处说明和上游兼容文件名中。
- 本仓库不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制。