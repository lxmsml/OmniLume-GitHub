# OmniLume — Windows 7 / 10 / 11 多系统桌面美化套件（Lume Desktop 1.1.7 衍生版）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目仅使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀）说明上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见 [`LICENSE`](LICENSE)。本项目不提供任何破解、绕过付费或绕过版权保护的功能；
> 在线音乐等第三方服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

OmniLume 把壁纸、Dock、灵动岛、桌面组件、音乐卡片等桌面美化能力整合在一起，并提供 Windows 7 / 10 / 11 的多系统版本。
**v1.2** 基于官方 **Lume Desktop 1.1.7** 制作：Win10/11 使用官方 1.1.7 完整文件；Win7 使用同一份 1.1.7 源码做兼容适配；并在 v1.1 基础上新增 11 种界面语言、修复汽水音乐连接后无法播放的问题。

## 支持系统

- **Windows 7 SP1 64 位**：使用 `OmniLume-Win7版`；需要可用的 WebView2 Runtime 109。液态玻璃、WinRT 通知、SMTC 媒体卡片、控制中心部分开关等功能不可用或自动降级。
- **Windows 10 64 位**：使用 `OmniLume-Win10-11完整版`；直接运行官方 1.1.7 完整文件，材质按官方设计回退（Win10 不启用真实液态玻璃）。
- **Windows 11 64 位**：使用 `OmniLume-Win10-11完整版`；完整功能，真实液态玻璃需系统支持（官方要求 Windows 11 25H2+ 及个性化材质体验）。
- 仅支持 64 位系统；Win7 未在真实 Windows 7 实机上完成全部功能验收，低配机器请自行测试。

## v1.2 发布文件

- `OmniLume-v1.2-Windows.zip`：统一压缩包，解压后为 `OmniLume-v1.2-Windows` 文件夹，内含：
  - `OmniLume-Win10-11完整版/`：Windows 10 / 11 可直接运行的完整目录（含音乐功能）
  - `OmniLume-Win7版/`：Windows 7 SP1 64 位兼容目录
  - `版本说明-请先读.txt`：版本说明与免责声明
- `OmniLume-Setup-1.2.exe`：多系统自动识别安装包（Win7 / Win10 / Win11，自动展示对应系统功能须知）。
- 所有文件放在 GitHub Releases，不提交到普通 Git 历史；`SHA256SUMS.txt` 随 Release 提供。

### v1.2 主要变化

- **多语言界面（重点）**：设置页“语言”下拉从 3 种扩展为 11 种：简体中文、繁體中文、English、日本語、한국어、Deutsch、Français、Español、Português、Русский、Italiano。
  - 设置页、标题栏、账户菜单、弹窗、诊断页、灵动岛缩略图与音乐播放错误提示均接入本地化；
  - 新增 `ui/i18n-packs.js` 离线翻译包（8 种新语言各 136 条核心文案），不联网、不调用在线翻译服务；
  - 缺失的长尾文案自动回退英文，非中文语言的原生菜单/对话框也统一走英文回退，不会退回中文。
- **修复汽水音乐无音源（重点）**：汽水音乐旧接口不再返回 `player_info`，导致所有歌曲 resolve 失败并提示“没有音乐源/暂未提供可播放音源”。
  - 现在当汽水 `audio` 请求失败时，自动读取公开分享页 `music.douyin.com/qishui/share/track` 的 `_ROUTER_DATA.track_page.audioWithLyricsOption.url` 作为回退音源；
  - 只接受 HTTPS 且域名属于抖音/汽水媒体域名列表的明文音频地址，不触碰加密/受保护音源，不绕过付费或版权保护；
  - 已在本机用汽水音乐账号实测 3 首歌曲均返回可播放地址，媒体请求 HTTP 206、`audio/mp4`。
- **重新构建**：Win10/11 与 Win7 两棵 1.1.7 源码树同步修改并重新编译 `LumeShell.exe`；两个发布目录的 UI 均为 716 个文件（新增 `i18n-packs.js`），启动自检 `ui-verified files=716 damaged=0`。
- **安装器**：更新为 `lume-multios-1.2.iss` / `OmniLume-Setup-1.2.exe`，版本号 1.2，安装前须知补充多语言与汽水音乐修复说明。
- **v1.1 已有内容继续保留**：官方 Lume Desktop 1.1.7 基线、右上角音乐入口与内置 Folia 音乐播放器（QQ 音乐 / 网易云 / 酷狗 / 汽水）、Win7 兼容适配、多系统自动识别安装器。

## 仓库结构

| 路径 | 说明 |
|---|---|
| `src/` | 历史快照：Lume Desktop 1.1.6 源码（保留用于 v1.0.0 对照） |
| `patches/omnilume-1.1.7-win7-music.patch` | v1.1 的 1.1.7 音乐回补 + Win7 兼容补丁（相对于上游 v1.1.7 源码） |
| `patches/omnilume-1.2-changed-files.zip` | v1.2 相对 v1.1 修改/新增的 17 个源码文件覆盖包（多语言 + 汽水音乐修复） |
| `patches/win7-compat.patch` | v1.0.0 的 1.1.6 Win7 兼容补丁（历史保留） |
| `installer/` | 当前/历史 Inno Setup 安装脚本（v1.2 使用 `lume-multios-1.2.iss`）、OmniLume 图标与品牌脚本 |
| `release-assets/` | Release 附件与 `SHA256SUMS.txt`（大文件不进入 Git 历史） |
| `docs/` | 安装包说明与移植说明 |
| `LICENSE` / `THIRD-PARTY.md` | AGPL-3.0 许可证与第三方组件说明 |
| `SOURCE-REVISION.txt` | 上游源码版本、提交号与补丁说明 |
| `RELEASE_NOTES.md` | 当前版本 Release 说明 |

## 源码与构建

v1.2 对应上游源码：**Lume Desktop v1.1.7**（源码提交 `f1711d705f760070d8e2162026c8114359aaddac`）：
<https://github.com/HloongDev/Lumedesktop/tree/v1.1.7>

1. 取得上游 v1.1.7 源码。
2. 应用 v1.1 补丁：`git apply patches/omnilume-1.1.7-win7-music.patch`（包含 1.1.7 音乐回补与 Win7 兼容改动）。
3. 解压 `patches/omnilume-1.2-changed-files.zip`，将其中的 `native-rebuild/` 覆盖到源码根目录（Win10/11 与 Win7 两棵源码树使用同一批修改文件；词典在 `ui/i18n-packs.js`）。
4. Win10/11 完整版用 MSVC + Windows SDK 10.0.26100 + CMake + Ninja 编译 `LumeShell`、`LumeMusicHost`；Win7 版使用同一套配置编译 `LumeShell`。
5. 使用 `installer/apply-branding.ps1` 写入 OmniLume 图标与版本信息，再用 Inno Setup 编译 `installer/lume-multios-1.2.iss`。
6. 将更新后的 `ui/`（716 个文件，不含 `payload-manifest.txt`）同时放入 `ui/` 与 `ui-recovery/`，并同步 `music-runtime/vendor/folia/electron/qishui/qishuiApiBridge.cjs`。

> 说明：仓库中的 `src/` 仍为 v1.0.0 对应的 1.1.6 快照；v1.2 对应源码 = 上游 v1.1.7 源码 + `omnilume-1.1.7-win7-music.patch` + `omnilume-1.2-changed-files.zip`。

## 出处与许可

- **原版项目：Lume Desktop**（作者 HloongDev，<https://github.com/HloongDev/Lumedesktop>）
  - v1.0.0 使用源码快照：1.1.6，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - v1.1 / v1.2 使用源码基线：1.1.7，tag `v1.1.7`，源码提交 `f1711d705f760070d8e2162026c8114359aaddac`
  - 官方 1.1.7 安装包校验 SHA-256：`7042f5e4d62e28837beb8357e4211d36e720e3e4dc7dcc032a14dfd94177e1fb`
- **主要参考的社区修改版：Lume Personal Preview（Lume Desktop 社区修改版 V7，版本 1.1.5.7）**（作者 C666249，<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了 Lume Personal Preview；v1.1 的 Win7 兼容补丁已迁移到官方 1.1.7 源码树。
- 第三方组件许可见 `THIRD-PARTY.md` 与发布包内的 `licenses/`、`NOTICE`、`SOURCES` 文件。
- 原项目按 AGPL-3.0 第 7 条保留商标条款：授权不包括使用 “Lume” 名称、标志和图标的权利。本项目使用自拟发布名称 **OmniLume** 与自绘图标；Lume 仅用于出处说明和上游兼容文件名。
- 本仓库不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制。
- 若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。