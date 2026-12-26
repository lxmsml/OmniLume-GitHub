# OmniLume v2.0.0 — Lume Desktop 1.1.7 多系统版（Win7 / Win10 / Win11）

> **非官方项目与免责声明**
> 本项目是基于 Lume Desktop 的非官方第三方衍生构建，与 Lume Desktop 原作者及官方没有任何隶属、授权或合作关系，不代表官方发布。
> 原版名称、标志、图标及相关权利归原作者所有；本项目使用自拟名称 **OmniLume**（保留 LUME 四个字母并加前缀），Lume 仅用于标注上游出处。
> 本项目按 **GNU AGPL-3.0** 发布，完整许可见仓库 `LICENSE`。本项目不提供任何破解、绕过付费或绕过版权保护的功能；第三方在线音乐服务的账号、内容与可用性由各平台决定，请遵守当地法律法规和各平台用户协议。
> 本软件按“现状”提供，不提供任何明示或默示担保，使用产生的直接或间接损失由使用者自行承担。

## 出处与致谢

- **原版项目：Lume Desktop**（作者：HloongDev；仓库：<https://github.com/HloongDev/Lumedesktop>）
  - v2.0.0 基线：**Lume Desktop 1.1.7**，tag `v1.1.7`，源码提交 `f1711d705f760070d8e2162026c8114359aaddac`
  - 官方 1.1.7 安装包校验 SHA-256：`7042f5e4d62e28837beb8357e4211d36e720e3e4dc7dcc032a14dfd94177e1fb`
- **主要参考的社区修改版：Lume Personal Preview**（作者：C666249；仓库：<https://github.com/C666249/Lume-Personal-Preview>）
  - 本项目在 Windows 7 兼容移植与多插件整合方案上参考了该社区修改版；v2.0.0 的 Win7 兼容改动已迁移到官方 1.1.7 源码树。
- **本项目：OmniLume v2.0.0**
  - 以官方 Lume Desktop 1.1.7 完整源码为基线，增加 Windows 7 兼容适配、恢复音乐功能、品牌图标替换与多系统打包。
  - 相对上游 1.1.7 的全部修改/新增源码见仓库补丁：`patches/omnilume-1.1.7-win7-music.patch`（作用于上游 `v1.1.7` 源码树）。

## 发布附件

| 文件 | 大小 | SHA-256 |
|---|---|---|
| `OmniLume-v2.0.0-Windows.zip` | 290,019,966 字节（约 276.58 MiB） | `3074CD05DD48049F8722929712BF6D893C35B75DC6261C8B50EBB49756366311` |
| `OmniLume-Setup-1.1.7.exe` | 202,465,024 字节（约 193.09 MiB） | `F165DFE5D0F0F48A043560D855A0A6F9F3BC102686D32CD88C017D9816CBABBB` |

- `OmniLume-v2.0.0-Windows.zip`：统一压缩包，解压后得到 `OmniLume-v2.0.0-Windows` 文件夹，内含：
  - `OmniLume-Win10-11完整版/`：Windows 10 / 11 64 位直接运行目录（含音乐功能）
  - `OmniLume-Win7版/`：Windows 7 SP1 64 位兼容运行目录
  - `版本说明-请先读.txt`：版本说明与免责声明
  - 压缩包内路径使用 UTF-8 编码，避免中文目录名乱码。
- `OmniLume-Setup-1.1.7.exe`：Inno Setup 多系统自动识别安装包（Win7 / Win10 / Win11，自动展示对应系统功能须知），支持 `/FORCEOS=win7|win10|win11` 与 `/VERYSILENT` 测试参数。
- `SHA256SUMS.txt`：上述附件的 SHA-256 校验值。

## v2.0.0 主要变化

1. **完整切换到官方 Lume Desktop 1.1.7**
   - 官方 1.1.7 安装包（v1.1.7）解包、校验通过后作为 Win10/11 完整版底包；
   - 官方 v1.1.7 源码树逐文件校验重建，Win7 源码树基于同一份 1.1.7 源码做三路合并与兼容修复；
   - 1.1.7 原生 `LumeShell.exe` 已移除旧版 Folia 音乐宿主，本构建重新接回。
2. **恢复右上角音乐功能**
   - 回补 Lume 1.1.6 随包的 `music-runtime/` 与 `music-runtime.json`；
   - 用 1.1.7 完整源码重新编译 `LumeMusicHost.exe` 并接通 1.1.7 原生外壳；
   - 恢复 `ui/app.js`、`ui/state.js` 中 1.1.7 被移除的音乐入口、音乐页、本地音乐导入、在线音乐平台连接入口与桌面音乐组件；
   - 已实测 Windows 10/11 完整版：右上角“音乐”按钮出现，可进入音乐页面并成功拉起 `LumeMusicProviderHost.exe`。
3. **Windows 7 兼容版重新构建**
   - 基于 1.1.7 源码合并 1.1.6 的 Win7 兼容改造 + 1.1.7 新接口适配；
   - 修复 `LumeIconHost` 兼容层链接、补充 Win7 自检分支；
   - 生成 Win7 版 `LumeShell.exe`、`LumeMusicHost.exe` 与更新后的 UI，并完成 OmniLume 品牌化；
   - 已实测启动：`ui-verified files=715`、`page-ready` 正常。
4. **安装包与试安装**
   - 重新编译统一多系统安装包，包含音乐运行时与更新后的 UI，并更新 Win7 / Win10 / Win11 功能须知；
   - 静默试安装 `/FORCEOS=win10` 与 `/FORCEOS=win7` 均通过，确认 `LumeMusicHost.exe`、`music-runtime`、`music-runtime.json`、更新后的 `ui/` 与 `ui-recovery/` 均完整落盘。

## 支持系统与限制

| 系统 | 使用版本 | 说明 |
|---|---|---|
| Windows 7 SP1 64 位 | Win7 版 | 需 WebView2 Runtime 109；液态玻璃降级为透明/纯色回退；WinRT 通知、SMTC 媒体卡片、控制中心部分开关等不可用或自动降级；音乐入口与文件已回补，但随包音乐运行时面向新版 Windows，Win7 下可能无法实际播放；未在真实 Win7 实机全面验收 |
| Windows 10 64 位 | Win10-11 完整版 | 直接运行官方 1.1.7 完整文件；已实测可启动并进入音乐页；Win10 不启用真实液态玻璃 |
| Windows 11 64 位 | Win10-11 完整版 | 完整功能；真实液态玻璃需 Windows 11 25H2+ 及系统个性化材质支持；未在本机 Win11 环境单独验收 |

其他说明：

- 仅支持 64 位系统；Win7 仅系统级 DPI 缩放，高分屏/多屏可能发虚。
- 程序数据仍保存在 `%LOCALAPPDATA%\Lume`（沿用上游目录名，以兼容已有配置）；卸载不会删除个人配置。
- 安装包支持测试参数：`/FORCEOS=win7`、`/FORCEOS=win10`、`/FORCEOS=win11` 强制指定分支，以及 `/VERYSILENT` 静默安装。
- 本压缩包内所有程序均未做数字签名；首次运行若被 SmartScreen 提示，请核对 SHA-256 后自行决定是否运行。
- 本仓库不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制；若原版作者认为本项目名称、说明或分发方式不妥，请通过仓库 Issue 联系，我们会及时调整或停止分发。