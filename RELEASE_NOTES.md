# OmniLume v1.4.5 — 多系统整合版补丁（Win10/11 完整版 + Win7 兼容版）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见仓库 `LICENSE`。本项目不提供任何破解、绕过付费或绕过版权保护的功能；第三方在线音乐服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - Win10/11 完整版基线：**Lume Desktop 1.1.6**（commit `a38f30bf86b495d70ab45ba488acd088090ac44e`），含 v1.3 多语言/节日修复与 v1.4 优化。
  - Win7 兼容版基线：**Lume Desktop 1.1.7**（tag `v1.1.7`，commit `f1711d705f760070d8e2162026c8114359aaddac`），沿用 v1.2 Win7 兼容源码树（11 种界面语言 + 汽水音乐回退）。
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了该社区修改版。
- **本项目：OmniLume v1.4.5**（非官方衍生构建，v1.4 的补丁修订版）

## 发布附件

| 文件 | 大小 | SHA-256 |
|---|---|---|
| `OmniLume-v1.4.5-Windows.zip` | 296,081,624 字节（约 282.36 MiB） | `400BBF7FB9D8E05C2C2624E877A4BD6A2C708A913FD311DB27EFE3741769328C` |
| `OmniLume-Setup-1.4.5.exe` | 210,641,238 字节（约 200.88 MiB） | `2E9A70FB2F138DE7B3C98FB39E5C63BFB83118775FAA94D957FF7354D8B6E358` |
| `omnilume-1.4.5-changed-files.zip` | 546,187 字节 | `2E2D2826FB87DC086C9283E47E53F3419488762D9D11EAAC77D28F311271FBF8` |
| `omnilume-1.4.5-win7-changed-files.zip` | 344,041 字节 | `9BBF8298AFB690C06AA9A704EEC81D0566FE04A90C25F8149C15B7750F824070` |
| `SHA256SUMS.txt` | — | 上述 4 个附件校验值 |

- `OmniLume-v1.4.5-Windows.zip`：绿色整合包，解压后含 `OmniLume-v1.4.5-Windows/OmniLume-Win10-11完整版/`、`OmniLume-v1.4.5-Windows/OmniLume-Win7兼容版/` 与 `版本说明-请先读.txt`。
- `OmniLume-Setup-1.4.5.exe`：Inno Setup 多系统自动识别安装包（中文）。Windows 7 安装兼容版，Windows 10/11 安装完整版；两步安装须知按所检测系统显示可用/不可用功能。
- `omnilume-1.4.5-changed-files.zip`：相对官方 1.1.6 基线的 76 个源码修改/新增文件，解压后 `native-rebuild/` 覆盖到 1.1.6 源码根目录可重建 Win10/11 版。
- `omnilume-1.4.5-win7-changed-files.zip`：相对 v1.2 Win7（1.1.7）源码树的 41 个修改文件，覆盖后可重建 Win7 兼容版。

## v1.4.5 主要改动（v1.4 的补丁修复）

### 1. 灵动岛唤起修复

- 灵动岛收起后顶部露出边缘由 6 DIP 加宽到 10 DIP，更容易看到与点到。
- 修复收起状态下点击胶囊底部圆角边缘被形状命中区域判定为空白、导致点击无效的问题；点击顶部边缘任意位置都能正常唤起并展开。
- 鼠标进入顶部露出区域时恢复悬停状态并捕获鼠标，原有展开/收起动画与布局保持不变。
- Win10 主机实测：鼠标移到顶部中央出现胶囊，直接点击顶部边缘即可正常展开。

### 2. 桌面图标隐藏修复（普通用户可自助恢复）

- **开关即时生效**：开启“图标隐藏”立即隐藏桌面图标；关闭立即恢复，不再出现点击后毫无反应。
- **详情页新增按钮**：设置页新增“立即隐藏桌面图标 / 恢复桌面图标”按钮，文案按当前状态自动切换。
- **重启自动恢复**：Lume 启动时不再继承上次“手动隐藏”状态，自动恢复桌面图标并重置 `manuallyHidden=false`；异常退出或重启不会把桌面图标留在隐藏状态。
- 保留原来的双击桌面空白处隐藏/显示、自动隐藏与任意输入恢复功能。
- Win10 主机实测：真实鼠标点击开关关闭→图标可见、开启→图标立即隐藏；详情页按钮隐藏/恢复往返生效；模拟隐藏后重启 Lume 图标自动恢复、配置重置为 `false`。

### 3. Windows 7 兼容修复同步

- **窗口按钮方块**：Win7 缺少 `Segoe Fluent Icons` / `Segoe MDL2 Assets` 字体，相关 UI 改用内联 SVG 图标（`titlebar.js/css`、`lume-modal.js`、`app.css`、`application-settings.js/css`）。
- **音乐页宿主**：随 Win7 包提供已修补的 `LumeMusicProviderHost.exe` 与代理 DLL（`LumeW7A.dll` / `LumeW7K.dll`），并在 `folia_music_runtime.cpp` 设置 `NODE_SKIP_PLATFORM_CHECK=1`，修复 Win7 缺少 `EventSetInformation` 等 API 导致的启动崩溃；Win7 虚拟机实测音乐页可正常打开。
- **WinHTTP 兼容**：新增 `platform/windows/winhttp_compat.h`，Win7 上 `WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY` 回退 `DEFAULT_PROXY` 并启用 TLS 1.1/1.2；覆盖 8 个源文件共 9 处 `WinHttpOpen`（壁纸下载、音乐 HTTP 流、天气、更新传输、账号 HTTP、音乐提供方 HTTP 等）。
- **SMTC 提示**：Win7 系统媒体控制不可用时提示改为“系统媒体控制在本系统不可用，应用内播放不受影响”。

### 4. 安装包与校验

- Inno Setup 6.7.4 重新编译 `installer/lume-multios-1.4.5.iss`，版本信息 `1.4.5.0`。
- 静默试装：Win10 分支 `exit=0`（7185 个文件，`LumeShell.exe` 1.4.5.0）；Win7 分支 `FORCEOS=win7` `exit=0`（7160 个文件，UI 717 个文件，含 `music-runtime/LumeW7A.dll`）；两个分支卸载均 `exit=0`。
- 验证边界：v1.4.5 增量（灵动岛/桌面图标）已在 Win10 主机用真实鼠标与 UI 校验验证；Win7 兼容修复沿用此前 Win7 SP1 x64 虚拟机验证结果，本轮 v1.4.5 对 Win7 包完成构建与安装包文件级核验，未重新进行 VM GUI 复测。

## 版本线说明

- **v1.4.5（本版）**：v1.4 的补丁修订版，修复灵动岛唤起、桌面图标隐藏交互与可恢复性，纳入 Win7 窗口/音乐/WinHTTP 兼容修复。
- **v1.4**：多系统整合版（Win10/11 完整版 1.1.6 + Win7 兼容版 1.1.7；根因加载回退、WebView2 109 兼容、45 秒首次等待与内存/CPU 优化）。
- **v1.3**：Win10/11 多语言 Bug 修复版（1.1.6 基线，实时语言切换 + 当地节日 + 卡片排版修复）。
- **v1.2**：Win7/Win10/Win11 多系统版（1.1.7 基线，11 种界面语言 + 汽水音乐回退）。
- **v1.0.0**：1.1.6 Win7 兼容初始版。

## 许可证与免责声明

本项目按 GNU AGPL-3.0 发布，完整许可见 `LICENSE` 与发布包内 `licenses/`。不提供任何破解、绕过付费或绕过版权保护的功能；在线音乐等第三方服务的账号、内容与可用性由各平台决定；本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。