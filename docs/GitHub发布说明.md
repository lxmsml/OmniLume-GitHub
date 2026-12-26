# GitHub 发布说明（Lume Win7 移植版）

## 结论

- 技术上可以发：安装包 167.8 MB，GitHub Release 单个附件上限 2 GB，放 Release 没问题；但超过 100 MB 的二进制不能直接提交进普通 git 仓库，必须走 Release 附件或 Git LFS。
- **当前版本不能直接按原样发布**，需要先做改名、换图标和补全源码/许可，原因见下面合规项。

## 发布前必须处理

1. **改名、换图标**
   - 原项目 README 写明：AGPL-3.0 第 7 条保留商标条款，授权不包括使用 “Lume” 名称、标志和图标的权利，分发修改版必须使用自己的名称和图标。
   - 当前 `Lume-智能安装包.exe`、快捷方式、窗口标题、托盘/图标仍使用 “Lume” 名称和从原程序提取的图标，需要改成新名字（例如 `OmniLume`）并换一套自己的图标。
   - 建议至少重命名安装程序/快捷方式/界面标题和图标；最稳妥是改源码中的产品名字符串后重新编译。
2. **公开完整对应源码**
   - AGPL-3.0 要求分发二进制时提供对应的完整源码。需要发布：
     - 修改后的源码树（`E:\LumeWin7\lume-win7\native-rebuild` 中的改动，至少包括 Win7 兼容层、CMake 改动、源码小改）；
     - `do_build_win7.bat`、安装包脚本 `lume-multios.iss`；
     - 原始 1.1.6 源码获取地址、上游 commit（见 `SOURCE-REVISION.txt`）、补丁文件和构建说明。
   - 最省事的做法：建一个公开仓库放修改后的源码，或者放“上游源码 + 我们生成的 patch + 一键构建脚本”。
3. **第三方组件与许可文件不能删**
   - 必须保留 `licenses/`、`LumeGlass.NOTICE`、`LumeMinimize.NOTICE.md`、`LumeMinimize.SOURCES.md`、`WidgetUI-LICENSE.txt`、`WidgetUI-SOURCES.md`、`WebView2-*`、`taskbar-runtime/LICENSE.md` 等全部文件。
   - `taskbar-runtime` 是 GPL-3.0（TranslucentTB 2026.1），`music-runtime` 含 Folia（AGPL-3.0），`wallpaper-runtime/mpv.exe` 是第三方 mpv，需保留各自的许可和源码/获取方式说明。原项目 `THIRD-PARTY.md` 和 `LICENSE` 也要一起放仓库。
4. **注意复用的 1.1.5 二进制**
   - 当前 Win10/11 完整版里的 `LumeMusicHost.exe`、`LumeLauncher.exe`、`music-runtime/` 是从本机已安装的 1.1.5 拷贝的，并非 1.1.6 源码重新构建。公开发布时最好改成用 1.1.6 源码构建的对应版本，或把对应版本的源码一起提供，否则存在“二进制与源码版本不对应”的合规风险。
   - 更保守的发布方式：GitHub 只发布 Win7 兼容版 + 源码；Win10/11 引导用户去用官方原版，不在本项目分发完整版二进制。
5. **不要在简介里加 AGPL 不允许的限制**
   - 不要写“禁止商用”“禁止二次修改”等额外限制；可以要求保留署名、许可证、不得冒充官方、不得使用原商标。
   - 可以声明“不提供任何担保、仅个人学习研究”。

## 建议的 GitHub 简介 / README 开头

```markdown
# OmniLume — 综合多插件桌面美化套件（Lume 1.1.6 Windows 7 兼容移植分支）

> 非官方项目。本项目与 Lume 原作者及官方没有任何关系，不代表官方发布。
> 基于 Lume 1.1.6 源码修改，按 AGPL-3.0 许可发布；Lume 名称、标志、图标不属于本项目的授权范围（已更换为本项目自己的名称与图标）。
> 上游源码：<填写官方仓库地址与 commit>；本项目修改源码：<填写本仓库地址/补丁文件>。

一个把 Lume 1.1.6 尽量移植到 Windows 7 SP1 64 位的实验性项目。因为 Win7 缺少 DirectComposition、WinRT 通知/媒体捕获等接口，部分功能会降级或不可用，不是官方完整效果。

## 支持系统
- Windows 7 SP1 64 位（主要目标；需要 WebView2 Runtime 109 版）
- Windows 10 / 11 64 位：安装包会自动识别并安装完整版；但本项目是 Win7 移植衍生版，日常使用请优先选择官方 Lume。

## 已知限制（重要）
- 液态玻璃：Win7 下 LumeGlass 为降级桩，透明/纯色回退；Win10/11 完整版保留真实液态玻璃。
- Win7 缺少 WinRT 通知、SMTC 媒体卡片、控制中心蓝牙/Wi-Fi 开关、截图权限，相关功能会不可用或自动降级。
- 原版任务栏美化核心仅支持 Windows 11；Win7 不包含，Win10 使用经典着色模式。
- Electron 音乐宿主（music-runtime）在 Win7 上可能无法启动。
- 仅 64 位系统；Win7 仅系统级 DPI 缩放；高分屏/多屏可能发虚。
- 本项目未在真实 Windows 7 实机上完成全面验收，仅完成源码移植、编译和导入表审计；请自行测试并反馈日志。
- 不存在任何明示或默示担保。

## 许可
- 本项目代码按 GNU AGPL-3.0 发布，完整许可见 LICENSE。
- 第三方组件许可见 licenses/、THIRD-PARTY.md 及各 NOTICE/SOURCES 文件。
- 本仓库不包含使用 Lume 商标或官方图标的权利。
```

## 发布操作建议

1. 确认改名与换图标（源码、安装包脚本、快捷方式、`SetupIconFile` 都要换）。
2. 本地建仓库：`README.md`、`LICENSE`、`THIRD-PARTY.md`、`licenses/`、源码或补丁、构建脚本、安装包脚本。
3. 把 `Lume-智能安装包.exe` 上传到 GitHub **Releases**，不要直接 `git add` 大文件。
4. 在 Release 说明里写清楚：支持系统、Win7 限制、需要 WebView2 109、非官方声明、SHA-256。
5. 本机当前没有 git 命令，也没有 GitHub CLI 登录状态，无法直接从这台电脑推送；需要先安装 git / 配置 GitHub 账号，或你手动在网页端上传。