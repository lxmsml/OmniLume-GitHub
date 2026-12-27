# OmniLume v1.2 — Lume Desktop 1.1.7 多系统版（Win7 / Win10 / Win11）

> **非官方项目与免责声明**
> 本项目是基于 Lume Desktop 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见仓库 `LICENSE`。本项目不提供任何破解、绕过付费或绕过版权保护的功能；第三方在线音乐服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - v1.1 / v1.2 基线：**Lume Desktop 1.1.7**，tag `v1.1.7`，源码提交 `f1711d705f760070d8e2162026c8114359aaddac`
  - 官方 1.1.7 安装包校验 SHA-256：`7042f5e4d62e28837beb8357e4211d36e720e3e4dc7dcc032a14dfd94177e1fb`
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Windows 7 兼容移植与多插件整合方案上参考了该社区修改版；v1.1 的 Win7 兼容改动已迁移到官方 1.1.7 源码树。
- **本项目：OmniLume v1.2**
  - 以官方 Lume Desktop 1.1.7 完整源码为基线，在 v1.1 基础上新增 11 种界面语言并修复汽水音乐无音源问题。
  - 相对上游 v1.1.7 的全部修改 = `patches/omnilume-1.1.7-win7-music.patch` + `patches/omnilume-1.2-changed-files.zip`。

## 发布附件

| 文件 | 大小 | SHA-256 |
|---|---|---|
| `OmniLume-v1.2-Windows.zip` | 290,037,168 字节（约 276.60 MiB） | `71B4D57B7109C76A64690D4AA34F02DF39A227189B91F9377448EA6FC1704F99` |
| `OmniLume-Setup-1.2.exe` | 202,526,398 字节（约 193.14 MiB） | `CA7670BB1E79900A9D0E01B40A93C60B63E4083192BF2D13D1055E32B74AA59B` |
| `omnilume-1.2-changed-files.zip` | 121,337 字节 | `3CFD3D7DDDAF2D21A158C5A5A4742101F9E22D0A5F6DF0BC4AE786CC44BB05F0` |

- `OmniLume-v1.2-Windows.zip`：统一压缩包，解压后得到 `OmniLume-v1.2-Windows` 文件夹，内含：
  - `OmniLume-Win10-11完整版/`：Windows 10 / 11 64 位直接运行目录（含音乐功能）
  - `OmniLume-Win7版/`：Windows 7 SP1 64 位兼容运行目录
  - `版本说明-请先读.txt`：版本说明与免责声明
  - 压缩包内路径使用 UTF-8 编码，避免中文目录名乱码。
- `OmniLume-Setup-1.2.exe`：Inno Setup 多系统自动识别安装包（Win7 / Win10 / Win11，自动展示对应系统功能须知），支持 `/FORCEOS=win7|win10|win11` 与 `/VERYSILENT` 测试参数。
- `omnilume-1.2-changed-files.zip`：v1.2 相对 v1.1 修改/新增的 17 个源码文件覆盖包（多语言 + 汽水音乐修复），供源码构建与合规留档。
- `SHA256SUMS.txt`：上述附件的 SHA-256 校验值。

## v1.2 主要变化

1. **新增 8 种界面语言，共支持 11 种语言**
   - 语言列表：简体中文 `zh-CN`、繁體中文 `zh-TW`、English `en`、日本語 `ja`、한국어 `ko`、Deutsch `de`、Français `fr`、Español `es`、Português `pt`、Русский `ru`、Italiano `it`。
   - 设置页“语言”下拉由 `SUPPORTED_LANGUAGES` 动态生成，选择后保存即可切换。
   - 设置页、标题栏、账户菜单、弹窗、诊断页、灵动岛缩略图、音乐播放错误提示接入 `t()`/`translateObject()` 本地化；原生菜单和对话框对非中文语言统一回退英文。
   - 新增离线翻译包 `ui/i18n-packs.js`（8 种新语言各 136 条核心文案）；缺失的长尾文案回退英文，不会出现中文残留；全程离线，不调用在线翻译服务。
   - 实测：Node 模块测试 11 种语言切换正常；Win10 本机以日语启动新构建，`ui-verified files=716 damaged=0`、`page-ready` 正常，随后已恢复原设置。

2. **修复汽水音乐连接后无法听歌 / 提示没有音乐源**
   - 原因：`qishui-music-api` 的 `/media/mget/` 不再返回 `track_entity.player_info`，导致所有汽水歌曲 resolve 失败（`Qishui returned no player information` → `not-playable`）。
   - 修复：在 `music-runtime/vendor/folia/electron/qishui/qishuiApiBridge.cjs` 中，当汽水 `audio` 请求失败时回退读取公开分享页 `music.douyin.com/qishui/share/track?track_id=...`，解析 `_ROUTER_DATA.loaderData.track_page.audioWithLyricsOption.url`；仅允许 HTTPS 且域名为抖音/汽水媒体域名的地址，不接触加密/受保护音源、不绕过付费或版权保护。
   - 实测：使用本机已登录汽水音乐账号，3 首测试歌曲均 resolve 成功，媒体请求返回 HTTP 206，内容为 `audio/mp4`（M4A）。
   - 同时将 UI 中的音乐播放错误提示改为可本地化文案。

3. **重新构建与打包**
   - 同步修改到 `source-1.1.7` 与 `source-1.1.7-win7` 两棵 1.1.7 源码树，重新编译 Win10/11 与 Win7 的 `LumeShell.exe` 成功（`BUILD_WIN10_EXIT=0`、`BUILD_WIN7_EXIT=0`）。
   - 两个发布目录的 `ui/` 与 `ui-recovery/` 均为 716 个文件（新增 `i18n-packs.js`），并同步汽水修复桥接文件；已重新写入 OmniLume 图标与版本 1.2 品牌信息。
   - Win10 本机冒烟测试：`webview-startup: ui-verified files=716 damaged=0`、`controller-ready`，自检 wallpaper/helpers/gpu-decode 通过（仅提示有 TranslucentTB 在运行，不影响）。
   - 重新编译安装器 `OmniLume-Setup-1.2.exe`（ISCC 编译成功，版本 1.2），安装前须知更新多语言与汽水修复说明。

## 支持系统与限制

| 系统 | 使用版本 | 说明 |
|---|---|---|
| Windows 7 SP1 64 位 | Win7 版 | 需 WebView2 Runtime 109；液态玻璃降级为透明/纯色回退；WinRT 通知、SMTC 媒体卡片、控制中心部分开关等不可用或自动降级；多语言与汽水桥接已同步，但随包音乐运行时面向新版 Windows，Win7 下可能无法实际播放；未在真实 Win7 实机全面验收 |
| Windows 10 64 位 | Win10-11 完整版 | 直接运行官方 1.1.7 完整文件；已实测可启动、多语言页面加载正常、汽水音乐音源解析正常；Win10 不启用真实液态玻璃 |
| Windows 11 64 位 | Win10-11 完整版 | 完整功能；真实液态玻璃需 Windows 11 25H2+ 及系统个性化材质支持；未在本机 Win11 环境单独验收 |

其他说明：

- 仅支持 64 位系统；Win7 仅系统级 DPI 缩放，高分屏/多屏可能发虚。
- 程序数据仍保存在 `%LOCALAPPDATA%\Lume`（沿用上游目录名，以兼容已有配置）；卸载不会删除个人配置。
- 多语言翻译为核心界面人工整理文案，少量长尾页面（如部分音乐页面正文、长篇用户协议）在非中文语言下保留英文或原语言回退。
- 安装包支持测试参数：`/FORCEOS=win7`、`/FORCEOS=win10`、`/FORCEOS=win11` 强制指定分支，以及 `/VERYSILENT` 静默安装。
- 本压缩包内所有程序均未做数字签名；首次运行若被 SmartScreen 提示，请核对 SHA-256 后自行决定是否运行。
- 本仓库不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制；若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。