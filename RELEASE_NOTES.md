# OmniLume v1.4 — 多系统整合版（Win10/11 完整版 + Win7 兼容版；根因修复内存/CPU 优化）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见仓库 `LICENSE`。本项目不提供任何破解、绕过付费或绕过版权保护的功能；第三方在线音乐服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - Win10/11 完整版基线：**Lume Desktop 1.1.6**（commit `a38f30bf86b495d70ab45ba488acd088090ac44e`），含 v1.3 多语言/节日修复。
  - Win7 兼容版基线：**Lume Desktop 1.1.7**（tag `v1.1.7`，commit `f1711d705f760070d8e2162026c8114359aaddac`），沿用 v1.2 Win7 兼容源码树（11 种界面语言 + 汽水音乐回退）。
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了该社区修改版。
- **本项目：OmniLume v1.4**（非官方衍生构建）

## 发布附件

| 文件 | 大小 | SHA-256 |
|---|---|---|
| `OmniLume-v1.4-Windows.zip` | 298,695,090 字节（约 284.86 MiB） | `1AB0C2A630F9E3013F51716323CF4E248AFB6FAB5B2336C49B5F1580ACAE150C` |
| `OmniLume-Setup-1.4.exe` | 210,592,486 字节（约 200.84 MiB） | `B97C431EE0C3309BC92BD06B5D9C4AFFAACD6B0CF3B6488CADF2E0FA63AB5E69` |
| `omnilume-1.4-changed-files.zip` | 507,477 字节 | `6AE3B68898A1669DC0C2288FF5905D7AC62137628D5824197BFB69B08029557E` |
| `omnilume-1.4-win7-changed-files.zip` | 187,719 字节 | `0D61F83E5E561B90F045D8EF78298066A885AD99A20404ED97C055CD9BE333C4` |

- `OmniLume-v1.4-Windows.zip`：绿色整合包，解压后含 `OmniLume-Win10-11完整版/`、`OmniLume-Win7兼容版/` 与 `版本说明-请先读.txt`。
- `OmniLume-Setup-1.4.exe`：Inno Setup 多系统自动识别安装包（中文）。Windows 7 安装兼容版，Windows 10/11 安装完整版；两步安装须知按所检测系统显示可用/不可用功能。
- `omnilume-1.4-changed-files.zip`：相对官方 1.1.6 基线的 67 个源码修改/新增文件，解压后 `native-rebuild/` 覆盖到 1.1.6 源码根目录可重建 Win10/11 版。
- `omnilume-1.4-win7-changed-files.zip`：相对 v1.2 Win7（1.1.7）源码树的 14 个修改文件，覆盖后可重建 Win7 兼容版。
- `SHA256SUMS.txt`：上述 4 个附件校验值。

## v1.4 主要改动

### 1. Windows 7 兼容根因修复（公开源码与 Win7 包同时生效）

- 新增 `platform/windows/library_loader_compat.h` 的 `LoadLibraryCompatW`：仅当 Win7 SP1 未安装 KB2533623、`LoadLibraryExW(..., LOAD_LIBRARY_SEARCH_*)` 返回 `ERROR_INVALID_PARAMETER (0x80070057)` 时，回退到 `LOAD_WITH_ALTERED_SEARCH_PATH`（绝对路径）或 `LoadLibraryW`（系统 DLL 名）；其他错误与受支持系统保持原加载路径。
- 替换全部生产代码加载点（11 个源文件）：WebView2Loader、笔记窗口、天气 ICU、更新通知/DPI、Media Foundation、最小化动画 Host/Hook、LumeGlass 材质、诊断报告、后台音乐、运行库自检、最小化辅助。
- WebView2 首次启动等待 **15 秒 → 45 秒**，适配未打补丁或机械硬盘的慢速首次初始化。
- 通过 `CoreWebView2EnvironmentOptions` 显式声明 `TargetCompatibleBrowserVersion=109.0.1518.0`，兼容 Win7 最后可用的 WebView2 Runtime 109。
- 同一修复已合入 Win10/11 1.1.6 分支和 Win7 1.1.7 兼容分支，不只是本地测试机补丁。

### 2. 内存（RAM）优化

- WebView2 传入后台降耗参数：`--disable-background-networking --disable-component-update --disable-sync --disable-default-apps --disable-extensions --disable-breakpad --disable-domain-reliability --disable-client-side-phishing-detection --metrics-recording-only --no-first-run --renderer-process-limit=1 --js-flags=--max-old-space-size=96` 及未使用的翻译/媒体路由/推荐/自动填充等功能关闭；**不禁用 `CalculateNativeWinOcclusion`**，保留窗口遮挡节流。
- 新增后台空闲工作集回收（`MaybeTrimIdleMemory`，复用现有 1 秒 UI 定时器）：Lume 不在前台或窗口最小化、且未播放 Lume 音乐时立即回收一次，并在后台期间每 60 秒再回收一次（`SetProcessWorkingSetSize` + `TrimWebViewProcessWorkingSets`）；前台使用和播放音乐时不触发。
- 本机实测（Windows 10 22H2，i7-7500U / 8GB / HDD，最小化到后台）：工作集回收后立即约 **108MB**、20 秒后约 **237MB**；作为对照，v1.3 同口径约 **600–670MB**（后台工作集未被及时回收）。私有提交内存约 **376–421MB**，受 WebView2/卡片状态影响。

### 3. CPU 优化

- 外部音乐卡片无外部播放器活动时，SMTC 查询从每秒一次降为约每 3 秒一次；有音乐播放/暂停时仍每秒响应。
- 灵动岛收起且仅显示日期/时钟时，不再每秒整帧重绘并上传玻璃，改为分钟/日期变化、展开、翻页动画或需要秒级刷新的紧凑组件（CPU/内存/网络/进度）时才重绘；可见卡片与动画刷新率不降。
- 空闲 CPU 本身较低且会随 WebView2 遮挡状态波动，本机观测约 **0.5–1.2 秒/20 秒**；本版重点是减少无谓轮询、后台服务与收起态重绘，不宣称固定百分比降幅。

## 验证记录

- **Win10 22H2 本机**：新 `LumeShell.exe` 启动成功，`webview-startup: page-ready elapsedMs=11485`；WebView2 子进程命令行确认带有 v1.4 降耗参数；后台占用见上。
- **Windows 7 SP1 x64（VirtualBox，WebView2 Runtime 109.0.1518.140，未安装 KB2533623）**：
  - v1.4 Win7 LumeShell 成功启动，`LumeShell.exe` 与 WebView2 子进程均运行；
  - 日志：`ui-verified files=716 damaged=0`、`environment-ready elapsedMs=6786`、`controller-ready elapsedMs=21871`、`navigation-complete elapsedMs=42369`、`page-ready elapsedMs=44413`——原 15 秒超时会失败，新 45 秒窗口内完成。
- **版本边界说明**：Win7 兼容版保留 11 种界面语言（v1.2/1.1.7 分支）；v1.3 的实时语言切换与当地节日算法修复只合入 Win10/11 的 1.1.6 完整版，不在 Win7 兼容版中虚标。
- **安装包**：Inno Setup 6.7.4 编译成功；Win10 分支静默试装 `exit=0`（`ProductName=OmniLume`、`FileVersion=1.4.0`、7185 个文件）；`FORCEOS=win7` 分支静默试装 `exit=0`（`FileVersion=1.4.0`、7156 个文件、含 Win7 `LumeShell.exe`），两分支均正常解压。

## 版本线说明

- **v1.4（本版）**：整合 Win10/11 完整版（1.1.6 + v1.3 修复 + v1.4 优化）与 Win7 兼容版（1.1.7 + Win7 兼容 + v1.4 根因修复/优化）。
- **v1.3**：Win10/11 多语言 Bug 修复版（1.1.6 基线，实时语言切换 + 当地节日 + 卡片排版修复）。
- **v1.2**：Win7/Win10/Win11 多系统版（1.1.7 基线，11 种界面语言 + 汽水音乐回退）。
- **v1.0.0**：1.1.6 Win7 兼容初始版。

## 许可证与免责声明

本项目按 GNU AGPL-3.0 发布，完整许可见 `LICENSE` 与发布包内 `licenses/`。不提供任何破解、绕过付费或绕过版权保护的功能；在线音乐等第三方服务的账号、内容与可用性由各平台决定；本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。
