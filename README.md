# OmniLume v1.4.7 — 资源占用优化维护版（Win10/11 完整版 + Win7 兼容版）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见 [`LICENSE`](LICENSE)。本项目不提供任何破解、绕过付费或绕过版权保护的功能；
> 在线音乐等第三方服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

**v1.4.7** 是面向资源占用的维护版：在保留全部功能、11 种语言、Win7 兼容以及 v1.4.5 灵动岛/桌面图标修复的前提下，降低 WebView2 主界面与托盘待机时的内存占用（主界面私有提交约降低 100MB，托盘待机工作集约 136MB → 10MB），并清理旧雨滴辅助程序依赖。

> **版本线说明**
> - **v1.4.7（本版）**：资源占用优化维护版，含两套运行目录——
>   - **Windows 10/11 完整版**：官方 **Lume Desktop 1.1.6** 源码 + v1.3 多语言/节日修复 + v1.4/v1.4.5 修复 + v1.4.7 资源优化；
>   - **Windows 7 兼容版**：官方 **Lume Desktop 1.1.7** Win7 兼容源码树（v1.2 分支，含 11 种界面语言）+ v1.4/v1.4.5 修复 + v1.4.7 资源优化。
> - **v1.4.5**：修复灵动岛唤起、桌面图标隐藏交互与可恢复性，纳入 Win7 窗口/音乐/WinHTTP 兼容修复。
> - **v1.4**：多系统整合版，Win7 根因加载回退、WebView2 109 兼容、45 秒首次等待与内存/CPU 优化。
> - **v1.3**：Windows 10/11，官方 1.1.6 基线，多语言实时刷新与当地节日修复。
> - **v1.2**：官方 1.1.7 基线的 Win7/Win10/Win11 多系统版，含汽水音乐音源回退。
> - **v1.0.0**：官方 1.1.6 Win7 兼容初始版。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - Win10/11 完整版基线：**Lume Desktop 1.1.6**，源码提交 `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - Win7 兼容版基线：**Lume Desktop 1.1.7**，tag `v1.1.7`，源码提交 `f1711d705f760070d8e2162026c8114359aaddac`
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了该社区修改版。
- **本项目：OmniLume v1.4.7**（非官方衍生构建）

## v1.4.7 资源优化（精准打击）

### 1. WebView2 主界面降耗

- 为 WebView2 开启低端设备内存模式（`--enable-low-end-device-mode`），并关闭硬件 GPU 进程（`--disable-gpu`），改由软件渲染合成；保留 `--js-flags=--max-old-space-size=96`。
- 本机 Windows 10 22H2 实测：主界面打开 15 秒时 Lume 相关进程私有提交内存约 **290MB**（优化前同口径约 385–400MB），约降低 **100MB**；最小化 6 秒后合计工作集约 **82MB**、私有提交约 271MB。
- 未引入牺牲 Win7/旧显卡兼容性的实验性参数；保留本地页面资源完整性校验。

### 2. 托盘待机工作集回收

- 修复仅托盘待机（关闭主界面后 `manager=null`）时不执行空闲工作集回收的问题：启动稳定 15 秒后回收一次，之后后台期间每 60 秒回收一次；主界面尚未显示完成、位于前台或正在播放音乐时不回收。
- 本机实测：仅托盘待机 22 秒时工作集由 **136MB → 10MB**（私有提交仍约 104MB，工作集回收不改变已提交页面）；桌面组件、Dock 与灵动岛正常工作。

### 3. 清理旧雨滴阶段常驻辅助程序依赖

- 本机停止并删除 `LumeIconGraft`、`LumenIslandClickWatcher`、`LumenTaskbarWatch` 三个旧辅助程序的自启动（共约 40MB 私有提交与持续轮询开销）；桌面图标显示/隐藏由 Lume 自带原生桌面图标运行时直接完成，不再依赖旧脚本。
- 该清理仅影响本机历史残留，不影响安装包在其他电脑上的使用。

### 4. Win7 兼容版同步

- 相同的 WebView2 低端模式/软件合成参数与托盘待机回收逻辑已合入 Win7 兼容版源码并重新编译；v1.4.5 全部修复保留。

## v1.4.5 修复（本版保留）

- 灵动岛收起时顶部露出边缘由 6 加宽到 10，修复点击圆角边缘唤不起的问题。
- 桌面“图标隐藏”开关点击立即隐藏/恢复；详情页新增“立即隐藏桌面图标 / 恢复桌面图标”按钮；重启 Lume 自动恢复桌面图标。
- Win7 窗口按钮内联 SVG、音乐页宿主兼容补丁、WinHTTP 代理/TLS 兼容与 SMTC 提示优化。

## v1.4 主要改动（本版保留）

- Windows 7 根因兼容：统一 `LoadLibraryCompatW` 加载回退、WebView2 首次启动等待 45 秒、声明兼容 WebView2 Runtime 109。
- 内存/CPU 优化：WebView2 后台降耗参数、空闲工作集回收、外部音乐轮询降频、灵动岛收起按分钟/内容变化重绘。

## 发布文件（GitHub Releases v1.4.7）

| 文件 | 大小 | SHA-256 |
|---|---|---|
| `OmniLume-v1.4.7-Windows.zip` | 296,081,608 字节 | `B4B0CB5CC383FF8ED7C40943C16BF33D1474F5DF042D05B74C6BFE82B574650F` |
| `OmniLume-Setup-1.4.7.exe` | 210,637,532 字节 | `D323F56BB6DC54C9AC6D2CF29FFF7575A9B5058D96DF4218B40C5383A88BE97F` |
| `omnilume-1.4.7-changed-files.zip` | 538,626 字节 | `0578C45A11D7492BEB1B190197662D1A1EEEDD9AA981797857C973B0EA46EA82` |
| `omnilume-1.4.7-win7-changed-files.zip` | 338,824 字节 | `2D39E7F3C1840E6B08F3C881275BB369C9F847E1E30312296E1E7A60ED6F682F` |

- `OmniLume-v1.4.7-Windows.zip`：绿色整合包，含 `OmniLume-Win10-11完整版/`、`OmniLume-Win7兼容版/` 与 `版本说明-请先读.txt`。
- `OmniLume-Setup-1.4.7.exe`：多系统自动识别安装包（中文，Inno Setup）：Win7 安装兼容版；Win10/11 安装完整版；安装前按系统显示可用/不可用功能须知。
- `omnilume-1.4.7-changed-files.zip`：相对官方 1.1.6 基线的 76 个源码修改/新增文件（v1.4.5 的 76 个 + v1.4.7 修改的 2 个）。
- `omnilume-1.4.7-win7-changed-files.zip`：相对 v1.2 Win7（1.1.7）源码树的 41 个修改文件（v1.4.5 的 41 个 + v1.4.7 修改的 2 个）。
- `SHA256SUMS.txt`：上述 4 个附件校验值。

详见 [`RELEASE_NOTES.md`](RELEASE_NOTES.md) 与 [`docs/v1.4.7发布说明.md`](docs/v1.4.7发布说明.md)。

## 支持系统

- **Windows 11 64 位**：安装完整版；真实液态玻璃需要 Windows 11 25H2+（官方限制）。
- **Windows 10 64 位**：安装完整版；液态玻璃按官方设计回退，保留 11 种语言实时切换与当地节日适配。
- **Windows 7 SP1 64 位**：安装兼容版；需要 WebView2 Runtime 109（建议安装常规系统更新）。无需预先安装 KB2533623；液态玻璃、通知/SMTC、控制中心开关等系统级功能降级或不可用。
- 仅支持 64 位系统。

## 仓库结构

| 路径 | 说明 |
|---|---|
| `src/` | 历史快照：Lume Desktop 1.1.6 官方源码（Win10/11 分支基线） |
| `patches/omnilume-1.4.7-changed-files.zip` | v1.4.7 相对 1.1.6 基线的 76 个源码修改/新增文件 |
| `patches/omnilume-1.4.7-win7-changed-files.zip` | v1.4.7 相对 v1.2 Win7（1.1.7）源码树的 41 个修改文件 |
| `patches/omnilume-1.4.5-*.zip` | v1.4.5 源码修改包（历史保留） |
| `patches/omnilume-1.4-*.zip`、`1.3`、`1.2`、`1.1.7-win7-music.patch`、`win7-compat.patch` | 历史版本源码修改包 |
| `installer/lume-multios-1.4.7.iss` | v1.4.7 多系统自动识别安装脚本（Inno Setup） |
| `release-assets/v1.4.7/SHA256SUMS.txt` | v1.4.7 发布附件校验值 |
| `docs/` | 各版本发布说明、安装包说明、Win7 移植说明 |
| `LICENSE` / `THIRD-PARTY.md` | AGPL-3.0 许可证与第三方组件说明 |
| `SOURCE-REVISION.txt` | 上游源码版本、提交号、分支与改动清单 |
| `RELEASE_NOTES.md` | 当前版本（v1.4.7）Release 说明 |

## 源码与构建

### Win10/11 完整版（1.1.6）

1. 取得官方 Lume Desktop 1.1.6 完整源码（即仓库 `src/`）。
2. 解压 `patches/omnilume-1.4.7-changed-files.zip`，将 `native-rebuild/` 覆盖到源码根目录。
3. 使用 MSVC 2022 + Windows SDK 10.0.26100 + CMake + Ninja，以 `windows-release` 预设编译 `LumeShell`。
4. 将编译产物与 `ui/`、`ui-recovery/`、`music-runtime/` 等运行目录组合；`installer/apply-branding.ps1 -Version 1.4.7` 写入 OmniLume 图标与版本信息。

### Win7 兼容版（1.1.7）

1. 取得 v1.2 的 1.1.7 Win7 兼容源码树（包含 Win7 加载器/接口兼容层、11 种界面语言、汽水音乐回退）。
2. 解压 `patches/omnilume-1.4.7-win7-changed-files.zip`，将 `native-rebuild/` 覆盖到该源码根目录。
3. 以 Win7 兼容配置编译 `LumeShell`，组合对应 `ui/` 与运行目录，再用 `apply-branding.ps1 -Version 1.4.7` 品牌化。

### 安装包

使用 Inno Setup 6.7.4 编译 `installer/lume-multios-1.4.7.iss` 生成 `OmniLume-Setup-1.4.7.exe`。