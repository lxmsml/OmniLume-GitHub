# OmniLume — Windows 7 / 10 / 11 多系统桌面美化套件（Lume Desktop 1.1.7 衍生版）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目仅使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀）说明上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见 [`LICENSE`](LICENSE)。本项目不提供任何破解、绕过付费或绕过版权保护的功能；
> 在线音乐等第三方服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

OmniLume 把壁纸、Dock、灵动岛、桌面组件、音乐卡片等桌面美化能力整合在一起，并提供 Windows 7 / 10 / 11 的多系统版本。
**v2.0.0** 是基于官方 **Lume Desktop 1.1.7** 重新制作的多系统版本：Win10/11 使用官方 1.1.7 完整文件；Win7 使用同一份 1.1.7 源码做兼容适配；并回补了右上角音乐入口与内置音乐页面。

## 支持系统

- **Windows 7 SP1 64 位**：使用 `OmniLume-Win7版`；需要可用的 WebView2 Runtime 109。液态玻璃、WinRT 通知、SMTC 媒体卡片、控制中心部分开关等功能不可用或自动降级。
- **Windows 10 64 位**：使用 `OmniLume-Win10-11完整版`；直接运行官方 1.1.7 完整文件，材质按官方设计回退（Win10 不启用真实液态玻璃）。
- **Windows 11 64 位**：使用 `OmniLume-Win10-11完整版`；完整功能，真实液态玻璃需系统支持（官方要求 Windows 11 25H2+ 及个性化材质体验）。
- 仅支持 64 位系统；Win7 未在真实 Windows 7 实机上完成全部功能验收，低配机器请自行测试。

## v2.0.0 发布文件

- `OmniLume-v2.0.0-Windows.zip`：统一压缩包，解压后为 `OmniLume-v2.0.0-Windows` 文件夹，内含：
  - `OmniLume-Win10-11完整版/`：Windows 10 / 11 可直接运行的完整目录（含音乐功能）
  - `OmniLume-Win7版/`：Windows 7 SP1 64 位兼容目录
  - `版本说明-请先读.txt`：版本说明与免责声明
- `OmniLume-Setup-1.1.7.exe`：多系统自动识别安装包（Win7 / Win10 / Win11，自动展示对应系统功能须知）。
- 所有文件放在 GitHub Releases，不提交到普通 Git 历史；`SHA256SUMS.txt` 随 Release 提供。

### v2.0.0 主要变化

- **基线升级**：从 Lume Desktop 1.1.6 切换到 **官方 Lume Desktop 1.1.7** 完整源码与官方 1.1.7 发布文件。
- **恢复音乐功能**：官方 1.1.7 停用了内置 Folia 在线播放器；本构建回补了 1.1.6 音乐运行时 `music-runtime/`，使用 1.1.7 源码重新编译 `LumeMusicHost.exe`，并恢复右上角“音乐”按钮、音乐页面、本地音乐导入、在线音乐平台入口（QQ 音乐 / 网易云 / 酷狗 / 汽水）和桌面音乐组件。
- **Win7 兼容适配**：基于同一份 1.1.7 源码移植 Win7 兼容层，保留任务栏/动态岛/壁纸等主功能，对 Win7 不可用接口做降级；优先保证功能完整，其次兼顾低配运行。
- **多系统安装器**：安装程序自动检测 Windows 版本，展示对应可用/不可用功能须知，支持 `/FORCEOS=win7|win10|win11` 测试参数。

## 仓库结构

| 路径 | 说明 |
|---|---|
| `src/` | 历史快照：Lume Desktop 1.1.6 源码（保留用于 v1.0.0 对照） |
| `patches/omnilume-1.1.7-win7-music.patch` | v2.0.0 的 1.1.7 音乐回补 + Win7 兼容补丁（相对于上游 v1.1.7 源码） |
| `patches/win7-compat.patch` | v1.0.0 的 1.1.6 Win7 兼容补丁（历史保留） |
| `installer/` | 当前/历史 Inno Setup 安装脚本、OmniLume 图标与品牌脚本 |
| `release-assets/` | Release 附件与 `SHA256SUMS.txt`（大文件不进入 Git 历史） |
| `docs/` | 安装包说明与移植说明 |
| `LICENSE` / `THIRD-PARTY.md` | AGPL-3.0 许可证与第三方组件说明 |
| `SOURCE-REVISION.txt` | 上游源码版本、提交号与补丁说明 |
| `RELEASE_NOTES.md` | 当前版本 Release 说明 |

## 源码与构建

v2.0.0 对应上游源码：**Lume Desktop v1.1.7**（源码提交 `f1711d705f760070d8e2162026c8114359aaddac`）：
<https://github.com/HloongDev/Lumedesktop/tree/v1.1.7>

1. 取得上游 v1.1.7 源码。
2. 应用本仓库补丁：`git apply patches/omnilume-1.1.7-win7-music.patch`（包含音乐回补与 Win7 兼容改动）。
3. Win10/11 完整版可按下述步骤构建 `LumeShell` / `LumeMusicHost`，或直接使用官方 1.1.7 发布文件并替换 `ui/app.js`、`ui/state.js` 与 `LumeMusicHost.exe`、补充 `music-runtime/`。
4. Win7 版使用 MSVC + Windows SDK 10.0.26100 + CMake + Ninja 配置 `native-rebuild` 并编译 `LumeShell`、`LumeMusicHost`、`LumeLauncher`、`LumeIconHost` 等目标。
5. 使用 `installer/apply-branding.ps1` 写入 OmniLume 图标与版本信息，再用 Inno Setup 编译 `installer/lume-multios-1.1.7.iss`。

> 说明：仓库中的 `src/` 仍为 v1.0.0 对应的 1.1.6 快照；v2.0.0 的相对应源码 = 上游 v1.1.7 源码 + 上述补丁（补丁内容包含全部修改/新增源码文件）。

## 出处与许可

- **原版项目：Lume Desktop**（作者 HloongDev，<https://github.com/HloongDev/Lumedesktop>）
  - v1.0.0 使用源码快照：1.1.6，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - v2.0.0 使用源码基线：1.1.7，tag `v1.1.7`，源码提交 `f1711d705f760070d8e2162026c8114359aaddac`
  - 官方 1.1.7 安装包校验 SHA-256：`7042f5e4d62e28837beb8357e4211d36e720e3e4dc7dcc032a14dfd94177e1fb`
- **主要参考的社区修改版：Lume Personal Preview（Lume Desktop 社区修改版 V7，版本 1.1.5.7）**（作者 C666249，<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了 Lume Personal Preview；v2.0.0 的 Win7 兼容补丁已迁移到官方 1.1.7 源码树。
- 第三方组件许可见 `THIRD-PARTY.md` 与发布包内的 `licenses/`、`NOTICE`、`SOURCES` 文件。
- 原项目按 AGPL-3.0 第 7 条保留商标条款：授权不包括使用 “Lume” 名称、标志和图标的权利。本项目使用自拟发布名称 **OmniLume** 与自绘图标；Lume 仅用于出处说明和上游兼容文件名。
- 本仓库不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制。
- 若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。