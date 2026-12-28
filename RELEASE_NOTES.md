# OmniLume v1.4.7 — 资源占用优化维护版（Win10/11 完整版 + Win7 兼容版）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见仓库 `LICENSE`。本项目不提供任何破解、绕过付费或绕过版权保护的功能；第三方在线音乐服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - Win10/11 完整版基线：**Lume Desktop 1.1.6**（commit `a38f30bf86b495d70ab45ba488acd088090ac44e`），含 v1.3 多语言/节日修复、v1.4/v1.4.5 修复与 v1.4.7 优化。
  - Win7 兼容版基线：**Lume Desktop 1.1.7**（tag `v1.1.7`，commit `f1711d705f760070d8e2162026c8114359aaddac`），沿用 v1.2 Win7 兼容源码树（11 种界面语言 + 汽水音乐回退）。
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了该社区修改版。
- **本项目：OmniLume v1.4.7**（非官方衍生构建，v1.4.5 的资源占用优化维护版）

## 发布附件

| 文件 | 大小 | SHA-256 |
|---|---|---|
| `OmniLume-v1.4.7-Windows.zip` | 296,081,608 字节 | `B4B0CB5CC383FF8ED7C40943C16BF33D1474F5DF042D05B74C6BFE82B574650F` |
| `OmniLume-Setup-1.4.7.exe` | 210,637,532 字节 | `D323F56BB6DC54C9AC6D2CF29FFF7575A9B5058D96DF4218B40C5383A88BE97F` |
| `omnilume-1.4.7-changed-files.zip` | 538,626 字节 | `0578C45A11D7492BEB1B190197662D1A1EEEDD9AA981797857C973B0EA46EA82` |
| `omnilume-1.4.7-win7-changed-files.zip` | 338,824 字节 | `2D39E7F3C1840E6B08F3C881275BB369C9F847E1E30312296E1E7A60ED6F682F` |
| `SHA256SUMS.txt` | — | 上述 4 个附件校验值 |

- `OmniLume-v1.4.7-Windows.zip`：绿色整合包，解压后含 `OmniLume-v1.4.7-Windows/OmniLume-Win10-11完整版/`、`OmniLume-v1.4.7-Windows/OmniLume-Win7兼容版/` 与 `版本说明-请先读.txt`。
- `OmniLume-Setup-1.4.7.exe`：Inno Setup 多系统自动识别安装包（中文）。Windows 7 安装兼容版，Windows 10/11 安装完整版；两步安装须知按所检测系统显示可用/不可用功能。
- `omnilume-1.4.7-changed-files.zip`：相对官方 1.1.6 基线的 76 个源码修改/新增文件（v1.4.5 的 76 个 + v1.4.7 修改的 2 个），解压后 `native-rebuild/` 覆盖到 1.1.6 源码根目录可重建 Win10/11 版。
- `omnilume-1.4.7-win7-changed-files.zip`：相对 v1.2 Win7（1.1.7）源码树的 41 个修改文件（v1.4.5 的 41 个 + v1.4.7 修改的 2 个），覆盖后可重建 Win7 兼容版。

## v1.4.7 主要改动（资源占用优化）

### 1. WebView2 主界面降耗（Win10/11 与 Win7 同步）

- 在 WebView2 启动参数中追加 `--enable-low-end-device-mode --disable-gpu`，改用软件渲染合成，保留原有 `--js-flags=--max-old-space-size=96` 与后台降耗参数。
- 本机 Windows 10 22H2 实测：主界面打开 15 秒时 Lume 相关进程私有提交内存约 **290MB**（优化前同口径约 385–400MB），约降低 100MB；最小化 6 秒后合计工作集约 82MB、私有提交约 271MB。
- 说明：Chromium 多进程的工作集（WS）直接相加会重复统计共享页，私有提交内存更能反映实际新增占用；不同卡片、音乐、壁纸状态会影响数值。

### 2. 托盘待机工作集回收

- 修复 `MaybeTrimIdleMemory()` 开头 `if(!manager) return;` 导致仅托盘待机时从不 Trim 的问题：去掉 manager 为空直接返回的限制，并增加 15 秒启动宽限期。
- 启动后等待 15 秒让桌面组件稳定，回收一次空闲工作集；后台期间每 60 秒回收一次；主界面仍隐藏/初始化时跳过，主界面在前台或正在播放音乐时不回收（Win7 分支保留 `BuiltInMusicEnabled() && music.Snapshot().playing` 判断）。
- 本机实测：仅托盘待机 10 秒约 135.7MB WS / 104.3MB 私有 → 22 秒 **10.1MB WS** / 104.3MB 私有；主界面 15 秒总计 532.5MB WS / 290.2MB 私有；最小化 6 秒后总计 **82.1MB WS** / 271.1MB 私有。

### 3. 清理旧雨滴阶段常驻辅助程序依赖

- 本机停止并删除 `LumeIconGraft`、`LumenIslandClickWatcher`、`LumenTaskbarWatch` 三个旧辅助程序的自启动（三个进程共约 7MB WS / 41.5MB 私有内存，且包含持续轮询与低层鼠标钩子）；桌面图标显示/隐藏由 Lume 自带 `desktop_icons_runtime` 直接控制，不依赖旧辅助程序。
- 该清理仅影响本机历史残留（旧辅助程序从未随 OmniLume 安装包发布），不影响安装包在其他电脑上的使用。

### 4. 验证记录

- **Win10 22H2 主机（i7-7500U / 8GB / HDD）**：
  - 优化前基线：托盘 12 秒 136.4MB WS / 104.4MB 私有；主界面 10 秒 547.3MB WS / 385MB 私有；25 秒 565.9MB WS / 400.5MB 私有；最小化 65 秒 255MB WS / 408MB 私有。
  - 优化后：托盘 10 秒 135.7MB WS / 104.3MB 私有 → 22 秒 10.1MB WS / 104.3MB 私有；主界面 15 秒 532.5MB WS / 290.2MB 私有；最小化 6 秒 82.1MB WS / 271.1MB 私有。
  - 打开主界面截图确认不使用 GPU 的参数下页面正常渲染（`E:\LumeWin11\logs\opt-nogpu.png`）；未做逐页交互与音乐页全量回归。
- **Win7 兼容版**：相同优化合入 1.1.7 源码分支并编译成功（`BUILD_WIN7_EXIT=0`）；本轮未启动 Win7 虚拟机重新进行 GUI 复测，v1.4.7 Win7 以构建通过与既有 v1.4/v1.4.5 VM 验证记录为边界。
- **源码变更范围**：相对 v1.4.5 仅修改 `platform/windows/webview_page_window.cpp` 与 `apps/shell/desktop_application.cpp` 两个文件，两套分支同步。

## v1.4.5 修复（本版保留）

- **灵动岛**：收起后顶部露出边缘由 6 DIP 加宽到 10 DIP；修复收起状态点击胶囊底部圆角边缘被形状命中区域判定为空白、导致点击无效的问题。
- **桌面图标隐藏**：开关点击立即隐藏/恢复；详情页新增“立即隐藏桌面图标 / 恢复桌面图标”按钮；重启 Lume 自动恢复桌面图标并重置 `manuallyHidden=false`。
- **Win7 兼容修复**：窗口按钮内联 SVG；音乐页宿主兼容补丁与代理 DLL；WinHTTP 代理/TLS 兼容；SMTC 不可用提示优化。

## 版本线说明

- **v1.4.7（本版）**：v1.4.5 的资源占用优化维护版，WebView2 低端内存模式/软件合成 + 托盘待机工作集回收 + 清理旧辅助程序依赖，Win10/11 与 Win7 两套分支同步。
- **v1.4.5**：v1.4 的补丁修订版，修复灵动岛唤起、桌面图标隐藏交互与可恢复性，纳入 Win7 窗口/音乐/WinHTTP 兼容修复。
- **v1.4**：多系统整合版（Win10/11 完整版 1.1.6 + Win7 兼容版 1.1.7；根因加载回退、WebView2 109 兼容、45 秒首次等待与内存/CPU 优化）。
- **v1.3**：Win10/11 多语言 Bug 修复版（1.1.6 基线，实时语言切换 + 当地节日 + 卡片排版修复）。
- **v1.2**：Win7/Win10/Win11 多系统版（1.1.7 基线，11 种界面语言 + 汽水音乐回退）。
- **v1.0.0**：1.1.6 Win7 兼容初始版。

## 许可证与免责声明

本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与原作者及官方无隶属、授权或合作关系，不代表官方发布。原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处和兼容文件名。本项目按 **GNU AGPL-3.0** 发布，完整许可见仓库 `LICENSE` 与各运行目录 `licenses/`；不提供任何破解、绕过付费或绕过版权保护的功能；第三方在线音乐服务的账号、内容与可用性由各平台决定；本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

- 原版项目：**Lume Desktop**（作者 HloongDev，<https://github.com/HloongDev/Lumedesktop>）
- 主要参考社区修改版：**Lume Personal Preview**（作者 C666249，<https://github.com/C666249/Lume-Personal-Preview>）
- 本项目：**OmniLume v1.4.7**