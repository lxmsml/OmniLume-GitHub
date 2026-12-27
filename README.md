# OmniLume v1.4.5 — 多系统整合版补丁（Win10/11 完整版 + Win7 兼容版）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见 [`LICENSE`](LICENSE)。本项目不提供任何破解、绕过付费或绕过版权保护的功能；
> 在线音乐等第三方服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

**v1.4.5** 是 v1.4 的补丁修订版：修复灵动岛收起后顶部边缘点击唤不起、桌面“图标隐藏”开关点击无即时反馈和缺少恢复入口的问题，并把 Win7 窗口按钮字体兼容、音乐页宿主兼容、WinHTTP 兼容等修复同步进公开 Win7 兼容版；同时继续提供 Windows 10/11 完整版与 Windows 7 兼容版。

> **版本线说明**
> - **v1.4.5（本版）**：补丁修订版，含两套运行目录——
>   - **Windows 10/11 完整版**：官方 **Lume Desktop 1.1.6** 源码 + v1.3 多语言/节日修复 + v1.4 根因修复与性能优化 + v1.4.5 修复；
>   - **Windows 7 兼容版**：官方 **Lume Desktop 1.1.7** Win7 兼容源码树（v1.2 分支，含 11 种界面语言）+ v1.4 根因修复与性能优化 + v1.4.5 修复。
> - **v1.4（历史 Release）**：多系统整合版，Win7 根因加载回退、WebView2 109 兼容、45 秒首次等待与内存/CPU 优化。
> - **v1.3（历史 Release）**：Windows 10/11，官方 1.1.6 基线，多语言实时刷新与当地节日修复。
> - **v1.2（历史 Release）**：官方 1.1.7 基线的 Win7/Win10/Win11 多系统版，含汽水音乐音源回退。
> - **v1.0.0**：官方 1.1.6 Win7 兼容初始版。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - Win10/11 完整版基线：**Lume Desktop 1.1.6**，源码提交 `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - Win7 兼容版基线：**Lume Desktop 1.1.7**，tag `v1.1.7`，源码提交 `f1711d705f760070d8e2162026c8114359aaddac`
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了该社区修改版。
- **本项目：OmniLume v1.4.5**（非官方衍生构建）

## v1.4.5 修复与改进

### 1. 灵动岛唤起修复

- 收起后顶部露出边缘由 6 DIP 加宽到 10 DIP，更容易看到与点到。
- 修复收起状态点击胶囊底部圆角边缘被形状命中区域判为空白的问题；点击顶部边缘任意位置都能正常唤起并展开。

### 2. 桌面图标隐藏修复

- 点击“图标隐藏”开关立即隐藏桌面图标，关闭立即恢复，不再出现点击后没反应。
- “图标隐藏”详情页新增“立即隐藏桌面图标 / 恢复桌面图标”按钮，文案随当前状态自动切换。
- Lume 启动时不再继承上次“手动隐藏”状态，异常退出或重启后自动恢复桌面图标并重置 `manuallyHidden=false`。
- 保留双击桌面空白处隐藏/显示、自动隐藏与任意输入恢复逻辑。

### 3. Windows 7 兼容修复同步

- 缺少 `Segoe Fluent Icons` / `Segoe MDL2 Assets` 字体时，窗口按钮与设置页图标改用内联 SVG，不再显示为方块。
- 随 Win7 包提供修补后的 `LumeMusicProviderHost.exe` 与 `LumeW7A.dll` / `LumeW7K.dll` 代理 DLL，并设置 `NODE_SKIP_PLATFORM_CHECK=1`，修复音乐页宿主在 Win7 缺少 `EventSetInformation` 等 API 的启动崩溃。
- 新增 `platform/windows/winhttp_compat.h`，Win7 上 `WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY` 回退 `DEFAULT_PROXY` 并启用 TLS 1.1/1.2；覆盖壁纸下载、音乐 HTTP 流、天气、更新传输、账号 HTTP、音乐提供方 HTTP 等 8 个文件共 9 处 `WinHttpOpen`。
- SMTC 不可用时提示改为“系统媒体控制在本系统不可用，应用内播放不受影响”。

## v1.4 主要改动（历史基线）

### 1. Windows 7 兼容根因修复（公开源码生效）

- 新增 `platform/windows/library_loader_compat.h` 的 `LoadLibraryCompatW`：仅当 Win7 SP1 未安装 KB2533623 且 `LoadLibraryExW(..., LOAD_LIBRARY_SEARCH_*)` 返回 `ERROR_INVALID_PARAMETER (0x80070057)` 时，回退到 Win7 可用的加载方式（绝对路径用 `LOAD_WITH_ALTERED_SEARCH_PATH`，系统 DLL 名用 `LoadLibraryW`）；其他错误与受支持系统保持原路径。
- 替换全部生产加载点：WebView2Loader、笔记窗口、天气 ICU、更新通知/DPI、Media Foundation、最小化 Host/Hook、LumeGlass 材质、诊断报告、后台音乐、运行库自检、最小化辅助。
- WebView2 首次启动等待由 15 秒延长至 45 秒，适配未打补丁或慢速机械硬盘；并显式声明兼容 WebView2 Runtime **109.0.1518.0**（最后一个支持 Win7 的版本）。
- 同时合入 Win10/11 1.1.6 分支与 Win7 1.1.7 兼容分支，并公开 `omnilume-1.4-win7-changed-files.zip`。

### 2. 内存（RAM）优化

- WebView2 通过 `CoreWebView2EnvironmentOptions` 传入后台降耗参数：关闭后台网络、组件更新、同步、默认应用、扩展、Breakpad、域可靠性、客户端钓鱼检测及不使用的翻译/媒体路由/推荐/自动填充服务等；`renderer-process-limit=1`；V8 堆上限 96MB。
- **未禁用 `CalculateNativeWinOcclusion`**，保留 WebView2 窗口遮挡节流。
- 新增后台空闲工作集回收：Lume 不在前台或窗口最小化、且未播放 Lume 音乐时立即回收一次 LumeShell 与 WebView2 子进程工作集，并在后台期间每 60 秒再回收一次；前台交互与播放音乐时不触发。

### 3. CPU 优化

- 外部音乐卡片在无外部播放器活动时，由每秒轮询降为约每 3 秒一次；有播放/暂停时保持每秒响应。
- 灵动岛收起且仅显示日期/时钟时不再每秒整帧重绘并上传玻璃，改为分钟/日期变化、展开、翻页动画或需要秒级刷新的紧凑组件时重绘；保留性能/频谱卡片按可见性采样，不降低可见卡片刷新率与动画优先级。

### 4. 实测参考

- Windows 10 22H2，i7-7500U / 8GB / HDD，最小化到后台：回收后工作集立即约 **108MB**、20 秒后约 **237MB**（v1.3 同口径约 600–670MB）；私有提交内存约 376–421MB。空闲 CPU 本身较低且随 WebView2 遮挡状态波动，观测约 **0.5–1.2 秒/20 秒**，不宣称固定百分比降幅。
- Windows 7 SP1 x64（VirtualBox，WebView2 109.0.1518.140，未安装 KB2533623）：v1.4 Win7 LumeShell 成功启动，日志显示 `ui-verified files=716 damaged=0`、`environment-ready 6.8s`、`controller-ready 21.9s`、`navigation-complete 42.4s`、`page-ready 44.4s`（新 45 秒超时内成功）。
- 不同卡片开启状态、音乐播放、动态壁纸和页面打开状态会影响实际占用。

## 发布文件（GitHub Releases v1.4.5）

| 文件 | 说明 |
|---|---|
| `OmniLume-v1.4.5-Windows.zip` | 绿色整合包：`OmniLume-v1.4.5-Windows/OmniLume-Win10-11完整版/` 与 `OmniLume-v1.4.5-Windows/OmniLume-Win7兼容版/`，附 `版本说明-请先读.txt` |
| `OmniLume-Setup-1.4.5.exe` | 多系统自动识别安装包（中文，Inno Setup）：Win7 安装兼容版；Win10/11 安装完整版；安装前按系统显示可用/不可用功能须知 |
| `omnilume-1.4.5-changed-files.zip` | 相对官方 1.1.6 基线的 76 个源码修改/新增文件 |
| `omnilume-1.4.5-win7-changed-files.zip` | 相对 v1.2 Win7 源码树的 41 个修改文件 |
| `SHA256SUMS.txt` | 上述文件 SHA-256 校验值 |

详见 [`RELEASE_NOTES.md`](RELEASE_NOTES.md) 与 [`docs/v1.4.5发布说明.md`](docs/v1.4.5发布说明.md)。

## 支持系统

- **Windows 11 64 位**：安装完整版；真实液态玻璃需要 Windows 11 25H2+（官方限制）。
- **Windows 10 64 位**：安装完整版；液态玻璃按官方设计回退，保留 11 种语言实时切换与当地节日适配。
- **Windows 7 SP1 64 位**：安装兼容版；需要 WebView2 Runtime 109（建议安装常规系统更新）。无需预先安装 KB2533623；液态玻璃、通知/SMTC、控制中心开关等系统级功能降级或不可用。
- 仅支持 64 位系统。

## 仓库结构

| 路径 | 说明 |
|---|---|
| `src/` | 历史快照：Lume Desktop 1.1.6 官方源码（Win10/11 分支基线） |
| `patches/omnilume-1.4.5-changed-files.zip` | v1.4.5 相对 1.1.6 基线的 76 个源码修改/新增文件 |
| `patches/omnilume-1.4.5-win7-changed-files.zip` | v1.4.5 相对 v1.2 Win7（1.1.7）源码树的 41 个修改文件 |
| `patches/omnilume-1.4-changed-files.zip` | v1.4 相对 1.1.6 基线的 67 个修改文件（历史保留） |
| `patches/omnilume-1.4-win7-changed-files.zip` | v1.4 相对 v1.2 Win7 源码树的 14 个修改文件（历史保留） |
| `patches/omnilume-1.3-changed-files.zip` | v1.3 相对 1.1.6 基线的 54 个修改文件（历史保留） |
| `patches/omnilume-1.1.7-win7-music.patch` | v1.1/v1.2 的 1.1.7 音乐回补 + Win7 兼容补丁 |
| `patches/omnilume-1.2-changed-files.zip` | v1.2 相对 v1.1 的修改文件 |
| `patches/win7-compat.patch` | v1.0.0 的 1.1.6 Win7 兼容补丁 |
| `installer/lume-multios-1.4.5.iss` | v1.4.5 多系统自动识别安装脚本（Inno Setup） |
| `installer/lume-multios-1.4.iss`、`lume-1.1.6-1.3.iss`、`lume-multios-1.2.iss` | 历史版本安装脚本 |
| `release-assets/v1.4.5/SHA256SUMS.txt` | v1.4.5 发布附件校验值 |
| `docs/` | 各版本发布说明、安装包说明、Win7 移植说明 |
| `LICENSE` / `THIRD-PARTY.md` | AGPL-3.0 许可证与第三方组件说明 |
| `SOURCE-REVISION.txt` | 上游源码版本、提交号、分支与改动清单 |
| `RELEASE_NOTES.md` | 当前版本（v1.4.5）Release 说明 |

## 源码与构建

### Win10/11 完整版（1.1.6）

1. 取得官方 Lume Desktop 1.1.6 完整源码（即仓库 `src/`）。
2. 解压 `patches/omnilume-1.4.5-changed-files.zip`，将 `native-rebuild/` 覆盖到源码根目录。
3. 使用 MSVC 2022 + Windows SDK 10.0.26100 + CMake + Ninja，以 `windows-release` 预设编译 `LumeShell`。
4. 将编译产物与 `ui/`、`ui-recovery/`、`music-runtime/` 等运行目录组合；`installer/apply-branding.ps1 -Version 1.4.5` 写入 OmniLume 图标与版本信息。

### Win7 兼容版（1.1.7）

1. 取得 v1.2 的 1.1.7 Win7 兼容源码树（包含 Win7 加载器/接口兼容层、11 种界面语言、汽水音乐回退）。
2. 解压 `patches/omnilume-1.4.5-win7-changed-files.zip`，将 `native-rebuild/` 覆盖到该源码根目录。
3. 以 Win7 兼容配置编译 `LumeShell`，组合对应 `ui/` 与运行目录，再用 `apply-branding.ps1 -Version 1.4.5` 品牌化。

### 安装包

使用 Inno Setup 6.7.4 编译 `installer/lume-multios-1.4.5.iss` 生成 `OmniLume-Setup-1.4.5.exe`。

## 历史版本

- **v1.4**：多系统整合版，Win7 根因加载回退、WebView2 109 兼容、45 秒首次启动等待与内存/CPU 优化。
- **v1.3**：Lume Desktop 1.1.6 原版界面修复版，11 种语言实时切换、组件目录统一、当地节假日、卡片排版/语法修复（Windows 10/11）。
- **v1.2**：Lume Desktop 1.1.7 多系统版，新增 11 种界面语言、修复汽水音乐无音源；Win7/Win10/Win11 多系统安装器。
- **v1.0.0**：Lume Desktop 1.1.6 Win7 兼容初始版。

## 出处与许可

- **原版项目：Lume Desktop**（作者 HloongDev，<https://github.com/HloongDev/Lumedesktop>）
  - 1.1.6 基线 commit：`a38f30bf86b495d70ab45ba488acd088090ac44e`（v1.0.0、v1.3、v1.4、v1.4.5 Win10/11）
  - 1.1.7 基线 commit：`f1711d705f760070d8e2162026c8114359aaddac`（v1.1、v1.2、v1.4、v1.4.5 Win7 兼容版）
- **主要参考的社区修改版：Lume Personal Preview**（作者 C666249，<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了该社区修改版。
- 第三方组件许可见 `THIRD-PARTY.md` 与发布包内 `licenses/`、`NOTICE`、`SOURCES` 文件。
- 原项目按 AGPL-3.0 第 7 条保留商标条款：授权不包括使用 “Lume” 名称、标志和图标的权利。本项目使用自拟发布名称 **OmniLume** 与自绘图标；Lume 仅用于出处说明和上游兼容文件名。
- 本仓库不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制。
- 若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。