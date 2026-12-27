# OmniLume v1.3 — Lume Desktop 1.1.6 原版界面修复版（11 种语言实时切换 + 本地节日适配）

> **非官方项目与免责声明**
> 本项目是基于 **Lume Desktop** 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见 [`LICENSE`](LICENSE)。本项目不提供任何破解、绕过付费或绕过版权保护的功能；
> 在线音乐等第三方服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

**v1.3** 基于官方 **Lume Desktop 1.1.6** 完整源码构建，恢复原版界面结构（原版启动台、原版控制中心，不添加额外系统托盘），集中修复多语言显示与当地节日适配问题。

> **版本线说明**
> - **v1.3（本版）**：基于官方 Lume Desktop **1.1.6** 源码，Windows 10 / 11 64 位；重点是原版界面基线上的多语言 Bug 修复（实时切换、统一组件目录、当地节假日、卡片排版与语法）。
> - **v1.2（历史版本，Release 仍可下载）**：基于官方 Lume Desktop **1.1.7** 的 Win7 / Win10 / Win11 多系统版，包含 11 种界面语言（非实时刷新）与汽水音乐音源修复。需要 Windows 7 版本请使用 v1.2。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - v1.3 基线：**Lume Desktop 1.1.6**，源码提交 `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - 本版使用官方 1.1.6 完整源码，按原版界面结构重新编译。
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了该社区修改版；v1.3 本身不包含 Win7 安装包，Win7 兼容版请下载 v1.2。
- **本项目：OmniLume v1.3**
  - 以官方 Lume Desktop 1.1.6 源码为基线，修复 11 种语言在桌面卡片、组件目录、节假日和即时切换上的问题。

## v1.3 主要修复

1. **桌面卡片语言实时切换**：在设置页语言选项中切换语言后不再需要重启。原生卡片通过 `Lume.WidgetLanguageChanged` 广播即时刷新：
   - 日历、时钟：重绘月/周/日期/星期首日与当地节日标记；
   - 天气：当前天气、地点、逐小时标签与提示文本即时刷新；
   - 黄历：非中文语言即时切换为本地日期、星期、是否公休与下一节假日；
   - 倒数日、番茄钟、性能、音频频谱、今日待办、图标收纳、音乐卡片：标题、按钮、提示与空状态文案即时本地化；
   - 灵动岛、组件目录（导航“桌面组件”）与相关会话界面同步刷新。
2. **11 种语言统一**：简体中文、繁體中文、English、日本語、한국어、Deutsch、Français、Español、Português、Русский、Italiano。
   - 组件目录 40 个模块/组件的名称与介绍全部本地化，不再出现日英混杂；
   - 灵动岛展开/收缩组件、样式与表头 59 个词条本地化；
   - 修复音乐卡片空状态中文标题、倒数日预设“春节/元旦”等中文标题、今日待办错误提示、收纳默认名称等残留中文。
3. **日历与节日按当地文化显示**（新增 `platform/windows/calendar/locale_holidays.h`）：
   - **日本**：元日、成人の日、建国記念の日、天皇誕生日、春分/秋分、昭和の日、憲法記念日、みどりの日、こどもの日、海の日、山の日、敬老の日、スポーツの日、文化の日、勤労感謝の日，并计算振替休日、国民の休日；
   - **韩国**：설날（农历正月初一±1 日）、부처님 오신 날、추석 及公历公休日；
   - **英语（en-US）**：美国联邦节假日（MLK Day、Presidents' Day、Memorial Day、Juneteenth、Thanksgiving 等，含星期制与观测日规则）；
   - **德国 / 法国 / 意大利 / 西班牙 / 葡萄牙 / 俄罗斯**：各国主要全国公休日，复活节相关节日按算法计算；
   - **中国大陆**：保留农历与传统节日及“休/班”角标；**台灣地区**：元旦、和平紀念日、兒童節、國慶日及农历传统节日；
   - 日历卡片节日标记、倒数日历主题、日期提示框与黄历卡片全部接入当地节日库；非中文语言不再显示中国农历节日。
4. **卡片排版、语法与细节修复**：
   - 日语时钟显示 `12月27日 日曜日`，韩语显示 `12월 27일 일요일`，繁體中文将“周日”改为“週日”；
   - 倒数日非中文不再在日期后重复追加星期（修复德语“Samstag, 6. Februar 2027 Samstag”）；修正 `days left / days ago` 在德/法/西/葡/俄/意中的语法；
   - 黄历卡片窄面板对长文案自动缩小字号，德语 `Neujahr · in 5 Tagen`、英语 `New Year's Day · 5d`、法语 `Jour de l'An · dans 5 j`、俄语 `Новый год · через 5 дн.` 等完整显示不截断；
   - 音乐卡片空状态标题、提示按钮与进度文本接入本地化。

## 发布文件（GitHub Releases v1.3）

| 文件 | 说明 |
|---|---|
| `OmniLume-v1.3-Windows.zip` | Windows 10 / 11 64 位绿色版，解压后运行 `OmniLume-v1.3-Windows\OmniLume-Win10-11完整版\LumeShell.exe` |
| `OmniLume-Setup-1.3.exe` | Windows 10 / 11 64 位安装包（Inno Setup，中文安装界面，可选桌面快捷方式） |
| `omnilume-1.3-changed-files.zip` | 相对官方 1.1.6 基线的 54 个源码修改/新增文件覆盖包 |
| `SHA256SUMS.txt` | 上述文件 SHA-256 校验值 |

详见 [`RELEASE_NOTES.md`](RELEASE_NOTES.md) 与 [`docs/v1.3发布说明.md`](docs/v1.3发布说明.md)。

## 支持系统

- **Windows 10 64 位**：完整运行（材质按官方设计回退，不启用真实液态玻璃）。
- **Windows 11 64 位**：完整运行（真实液态玻璃需系统支持，官方要求 Windows 11 25H2+ 及个性化材质体验）。
- 仅支持 64 位；**Windows 7 用户请下载 v1.2 Release 的 Win7 兼容版**。

## 仓库结构

| 路径 | 说明 |
|---|---|
| `src/` | 历史快照：Lume Desktop 1.1.6 官方源码（v1.3 的基线） |
| `patches/omnilume-1.3-changed-files.zip` | v1.3 相对 1.1.6 基线的 54 个修改/新增源码文件覆盖包 |
| `patches/omnilume-1.1.7-win7-music.patch` | v1.1 的 1.1.7 音乐回补 + Win7 兼容补丁（v1.2 使用） |
| `patches/omnilume-1.2-changed-files.zip` | v1.2 相对 v1.1 的 17 个源码文件覆盖包（v1.2 使用） |
| `patches/win7-compat.patch` | v1.0.0 的 1.1.6 Win7 兼容补丁（历史保留） |
| `installer/lume-1.1.6-1.3.iss` | v1.3 Inno Setup 安装脚本（Windows 10/11 64 位） |
| `installer/lume-multios-1.2.iss` | v1.2 多系统自动识别安装脚本（历史保留） |
| `release-assets/v1.3/SHA256SUMS.txt` | v1.3 发布附件校验值（二进制附件通过 Releases 发布，不进入 Git 历史） |
| `docs/` | 安装包说明、v1.3 发布说明与移植说明 |
| `LICENSE` / `THIRD-PARTY.md` | AGPL-3.0 许可证与第三方组件说明 |
| `SOURCE-REVISION.txt` | 上游源码版本、提交号与补丁说明 |
| `RELEASE_NOTES.md` | 当前版本（v1.3）Release 说明 |

## 源码与构建

v1.3 对应上游源码：**Lume Desktop v1.1.6**（源码提交 `a38f30bf86b495d70ab45ba488acd088090ac44e`）：

1. 取得官方 1.1.6 完整源码（即本仓库 `src/` 快照）。
2. 解压 `patches/omnilume-1.3-changed-files.zip`，将其中的 `native-rebuild/` 覆盖到源码根目录。
3. 使用 MSVC 2022 + Windows SDK 10.0.26100 + CMake + Ninja，以 `windows-release` 预设编译 `LumeShell`（`LumeShell.exe` 约 10.5 MB）。
4. 将编译产物与 `ui/`、`ui-recovery/`、`music-runtime/` 等运行目录组合；使用 `installer/apply-branding.ps1 -Version 1.3` 写入 OmniLume 图标与版本信息。
5. 使用 Inno Setup 6 编译 `installer/lume-1.1.6-1.3.iss` 生成 `OmniLume-Setup-1.3.exe`。

### 验证

- 节日/多语言逻辑单元测试（`holiday_test`）：日本 2026 全部法定节假日与振替/国民休日、德/法/意复活节相关节日、美国 2026 联邦假日、韩国/俄罗斯/台湾地区节日、下一节日计算、天气本地化、繁體“週日”、`LanguageRevision` 行为全部通过，`failures=0`。
- 组件目录 Node 检查：`ui/catalog.js` 全部模块/组件名称与介绍均有对应语言翻译。
- 桌面卡片矩阵：11 种语言 × 13 个可见卡片窗口全部截图核对（`zh-CN / zh-TW / en / ja / ko / de / fr / es / pt / ru / it`），时钟、日历、天气、黄历、倒数日、音乐、番茄钟、性能、今日待办、收纳、频谱均统一为所选语言，无截断与中英日混杂。

## 历史版本（v1.2）

- v1.2 基于 Lume Desktop 1.1.7：新增 11 种界面语言、修复汽水音乐无音源；提供 Win7/Win10/Win11 多系统安装器与压缩包。详见 GitHub Release v1.2。
- v1.0.0 基于 Lume Desktop 1.1.6：Win7 兼容改造初始版本。

## 出处与许可

- **原版项目：Lume Desktop**（作者 HloongDev，<https://github.com/HloongDev/Lumedesktop>）
  - v1.0.0 / **v1.3** 使用源码基线：1.1.6，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`
  - v1.1 / v1.2 使用源码基线：1.1.7，tag `v1.1.7`，源码提交 `f1711d705f760070d8e2162026c8114359aaddac`
- **主要参考的社区修改版：Lume Personal Preview（Lume Desktop 社区修改版 V7，版本 1.1.5.7）**（作者 C666249，<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Win7 兼容移植与多插件整合方案上参考了 Lume Personal Preview。
- 第三方组件许可见 `THIRD-PARTY.md` 与发布包内的 `licenses/`、`NOTICE`、`SOURCES` 文件。
- 原项目按 AGPL-3.0 第 7 条保留商标条款：授权不包括使用 “Lume” 名称、标志和图标的权利。本项目使用自拟发布名称 **OmniLume** 与自绘图标；Lume 仅用于出处说明和上游兼容文件名。
- 本仓库不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制。
- 若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。