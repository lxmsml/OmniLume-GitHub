# OmniLume v1.0.0 — Windows 7 兼容移植与多系统智能安装包

> 非官方项目。本项目与 Lume Desktop、Lume Personal Preview 的作者及官方没有任何关系，不代表官方发布。
> 发布名称：**OmniLume**（保留 LUME 四个字母并加前缀；Lume 名称仅用于标注上游出处）。

## 出处与致谢

OmniLume 是一套综合多插件桌面美化套件，本版本基于以下上游项目整理和移植：

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - 源码快照：1.1.6，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - Win10/11 完整版直接使用其官方 v1.1.6 发布文件作为运行基础，不再混用旧版运行文件。
- **主要参考的社区修改版：Lume Personal Preview（Lume Desktop 社区修改版 V7，版本 1.1.5.7）**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Windows 7 兼容移植思路和多插件整合方案上主要借鉴了该社区修改版；本版本运行目录中已不再包含 1.1.5.7 二进制。
- **本项目：OmniLume**
  - 在 Lume Desktop 1.1.6 源码上增加 Windows 7 SP1 x64 兼容补丁，统一 Win7 兼容版与 Win10/11 完整版的 1.1.6 运行文件，并替换发布名称、安装后程序图标与安装程序品牌信息。

## 发布附件

| 文件 | 大小 | SHA-256 |
|---|---|---|
| `OmniLume-Setup.exe` | 188,644,033 字节（约 179.90 MiB） | `896A852B6FD86082A200EFE5CA2E5F4A4DCB81B34A33A63AFF153CF4D00298D9` |
| `OmniLume-Win7-Setup.exe` | 82,242,682 字节（约 78.43 MiB） | `438B0FA23670FF8267A783C22FB446C2608A1768BED2B53F0B3B7F9030BB42A6` |

- `OmniLume-Setup.exe`：Inno Setup 多系统智能安装包，自动检测系统版本，无需手动选择。
- `OmniLume-Win7-Setup.exe`：Windows 7 兼容版独立安装包。
- 安装程序图标与安装后程序/快捷方式图标均为 OmniLume 自制液态玻璃图标；程序内部仍保留上游兼容文件名（如 `LumeShell.exe`）。

## 支持系统与安装分支

| 系统 | 安装分支 | 说明 |
|---|---|---|
| Windows 7 SP1 64 位 | Win7 兼容版 | 需要支持 Win7 的 WebView2 Runtime 109；液态玻璃降级为透明/纯色回退，部分 WinRT 功能不可用或自动降级；启动器、音乐宿主与 `music-runtime/` 均为 1.1.6 |
| Windows 10 64 位 | Win10/11 完整版 | 官方 Lume Desktop 1.1.6 运行文件；保留真实液态玻璃、1.1.6 音乐运行时、壁纸运行时；任务栏为经典着色模式 |
| Windows 11 64 位 | Win10/11 完整版 | 官方 Lume Desktop 1.1.6 运行文件；完整功能，包含 Win11 原生透明任务栏核心 |

其他说明：

- 仅支持 64 位系统；Windows 7 需要 SP1，Windows 10 建议 2004（19041）及以上。
- 默认安装到 `C:\Program Files\OmniLume`（Win7 独立安装包为 `C:\Program Files\OmniLume-Win7`），可自行修改目录；不会修改原版 Lume 目录。
- 安装完成会创建桌面快捷方式、开始菜单项和卸载程序。
- 程序数据仍保存在 `%LOCALAPPDATA%\Lume`（沿用上游目录名，以兼容已有配置）；卸载不会删除个人配置。
- 安装包支持测试参数：`/FORCEOS=win7`、`/FORCEOS=win10`、`/FORCEOS=win11` 强制指定分支，以及 `/VERYSILENT` 静默安装。

## 主要功能

- 静态与动态壁纸
- Dock、启动台与桌面图标管理
- 灵动岛、顶部状态条、日历、待办、倒数日与桌面时钟
- 音乐卡片、歌词可视化与在线音乐平台适配
- 桌面组件与多插件协同
- 任务栏美化（按 Windows 版本支持不同）

## 已知限制

- Windows 7 仅完成源码移植、编译与导入表审计，尚未在真实 Windows 7 实机上完成全面验收。
- Windows 7 下缺少 DirectComposition、WinRT 通知、SMTC 媒体卡片、控制中心蓝牙/Wi-Fi 开关、截图捕获权限等接口，相关功能会不可用或自动降级。
- 液态玻璃在 Win7 下为降级回退；Win10/11 完整版保留真实液态玻璃。
- Electron 音乐运行时（music-runtime）在 Win7 上可能无法启动。
- 仅支持 64 位系统；Win7 仅系统级 DPI 缩放，高分屏/多屏可能发虚。
- 本软件不提供任何明示或默示担保。

## 许可证与源码

- 本项目修改后的代码按 **GNU Affero General Public License v3.0（AGPL-3.0）** 发布，完整许可见仓库 `LICENSE`。
- Win10/11 完整版对应源码为仓库 `src/` 中的 Lume Desktop 1.1.6 源码快照；Win7 版在此基础上应用 `patches/win7-compat.patch`，构建说明见 `BUILDING.md`。
- 第三方组件许可见仓库 `THIRD-PARTY.md`、`src/licenses/` 及各 `NOTICE` / `SOURCES` 文件；安装包内保留同样文件。
- 根据 AGPL-3.0 第 7 条，原项目名称、标志和图标不在授权范围内；本项目使用自行准备的 **OmniLume** 发布名称和图标，不冒充官方发布。