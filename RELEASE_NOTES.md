# OmniLume v1.0.0 — Windows 7 兼容移植与多系统智能安装包

> 非官方项目。本项目与 Lume Desktop、Lume Personal Preview 的作者及官方没有任何关系，不代表官方发布。
> 本文件为发布说明草稿；当前附件仍是改名前的内部构建，公开发布前请先完成改名、换图标并重新打包。

## 出处与致谢

OmniLume 是一套综合多插件桌面美化套件，本版本主要基于以下项目整理和移植：

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - 源码快照：1.1.6，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - 功能：壁纸、Dock、灵动岛、桌面组件、任务栏美化、音乐等。
- **主要借鉴的 Windows 10 社区修改版：Lume Personal Preview（Lume Desktop 社区修改版 V7，版本 1.1.5.7）**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在兼容实现和完整版运行文件上主要借鉴并沿用了该社区修改版的方案与文件。
- **本项目：OmniLume**（多插件整合与 Windows 7 兼容移植分支）
  - 在原版 1.1.6 源码基础上增加 Windows 7 SP1 x64 兼容层，并整合 Lume Personal Preview 1.1.5.7 的运行实现，形成 Win7 兼容精简版与 Win10/11 完整版统一安装包。

## 安装包信息

- 文件名：`Lume-智能安装包.exe`（改名前的内部构建）
- 大小：168.06 MiB（176,221,248 字节）
- SHA-256：`857F00AE08F799587EE975FCB3839749586675CCEB6637AC15C2F7F547684CF6`
- 安装程序图标：已替换为 OmniLume 自制液态玻璃图标；安装后的程序与快捷方式图标保持不变。
- 类型：Inno Setup 多系统智能安装包，自动检测系统版本，无需手动选择。

## 支持系统与安装分支

| 系统 | 安装分支 | 说明 |
|---|---|---|
| Windows 7 SP1 64 位 | Win7 兼容精简版 | 需安装支持 Win7 的 WebView2 Runtime 109；液态玻璃降级为透明/纯色回退，部分 WinRT 功能不可用或自动降级 |
| Windows 10 64 位 | Win10/11 完整版 | 保留真实液态玻璃、音乐运行时、壁纸运行时；任务栏为经典着色模式 |
| Windows 11 64 位 | Win10/11 完整版 | 完整功能，包含 Win11 原生透明任务栏核心 |

其他说明：

- 仅支持 64 位系统；Windows 7 需要 SP1，Windows 10 建议 2004（19041）及以上。
- 默认安装到 `C:\Program Files\LumeMulti`，可自行修改目录；不会修改原版 Lume 目录。
- 安装完成会创建桌面快捷方式、开始菜单项和卸载程序。
- 不想安装时，也可以直接使用目录中的 `Lume-Win7版` 或 `Lume-Win10-11完整版` 便携版。
- 安装包支持测试参数：`/FORCEOS=win7`、`/FORCEOS=win10`、`/FORCEOS=win11` 强制指定分支，以及 `/VERYSILENT` 静默安装。

## 主要功能

- 静态与动态壁纸
- Dock、启动台与桌面图标管理
- 灵动岛、顶部状态条、日历、待办、倒数日与桌面时钟
- 音乐卡片、歌词可视化与在线音乐平台适配
- 桌面组件与多插件协同
- 任务栏美化（按 Windows 版本支持不同）

## 已知限制

- Windows 7 仅完成源码移植、编译和导入表审计，尚未在真实 Windows 7 实机上完成全面验收。
- Windows 7 下缺少 DirectComposition、WinRT 通知、SMTC 媒体卡片、控制中心蓝牙/Wi-Fi 开关、截图捕获权限等接口，相关功能会不可用或自动降级。
- 液态玻璃在 Win7 下为降级回退；Win10/11 完整版保留真实液态玻璃。
- Electron 音乐宿主（music-runtime）在 Win7 上可能无法启动。
- 仅支持 64 位系统；Win7 仅系统级 DPI 缩放，高分屏/多屏可能发虚。
- Win10/11 完整版中的部分运行文件来自 Lume Personal Preview 1.1.5.7，与仓库中 1.1.6 源码并非同一构建版本。
- 本软件不提供任何明示或默示担保。

## 许可证与源码

- 本项目修改后的代码按 **GNU Affero General Public License v3.0（AGPL-3.0）** 发布，完整许可见仓库 `LICENSE`。
- 第三方组件许可见仓库 `THIRD-PARTY.md`、`src/licenses/` 及各 `NOTICE` / `SOURCES` 文件。
- 对应源码、安装脚本和构建说明均保存在本仓库。
- 根据 AGPL-3.0 第 7 条，原项目名称、标志和图标不在授权范围内；公开分发修改版时必须使用本项目自己的名称和图标，不得冒充官方发布。

## 发布前待处理（内部草稿提示，正式发布时删除本节）

1. 安装包图标已替换为 OmniLume 自制图标；仍需将程序窗口标题、托盘图标、安装后快捷方式及程序文件中的 “Lume” 名称与原程序图标替换为 OmniLume 自制名称与图标，并重新构建。
2. 更新附件文件名与 SHA-256。
3. 确认 Win10/11 完整版二进制与所提供源码的对应关系，或按 `PUBLISH-CHECKLIST.md` 调整发布范围。
4. 上传附件到 GitHub Releases，不要在 Release 说明中加入“禁止商用”“禁止二次修改”等与 AGPL 冲突的限制。