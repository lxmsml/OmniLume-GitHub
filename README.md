# OmniLume — 综合多插件桌面美化套件（Windows 7 兼容移植分支）

> 本地发布仓库，当前尚未发布到 GitHub，也尚未完成公开发布前的改名与换图标。
> 非官方项目，与 Lume 原作者及官方没有任何关系，不代表官方发布。
> 名称说明：当前按需求暂用 `OmniLume` 作为本地项目名；公开分发前请确认 Lume 名称的商标授权，或改成不含 Lume 的产品名，仅在不同版本的出处说明中保留 Lume 署名。

OmniLume 是一套综合多插件桌面美化套件，目标是把壁纸、Dock、灵动岛、桌面组件、音乐卡片等能力整合到同一个桌面平台中，并基于 Lume 1.1.6 源码提供 Windows 7 SP1 64 位兼容移植版本。本仓库不是单一的 Win7 安装包仓库，后续还会继续放入多插件源码、插件资源、各版本安装包、构建产物和相关文档。

## 支持系统

- Windows 7 SP1 64 位：兼容移植目标，需要 WebView2 Runtime 109 版。
- Windows 10 / 11 64 位：智能安装包会自动识别并安装完整版；日常使用建议优先选择官方 Lume。

## 主要插件与能力

- 动态/静态壁纸
- Dock 与桌面图标管理
- 灵动岛与顶部状态条
- 桌面组件（日历、待办、时钟等）
- 音乐卡片、歌词与可视化效果
- 任务栏美化（按系统版本支持不同）

后续新增插件和版本都直接放在本仓库的对应目录中。

## 当前版本与限制

- 智能安装包自动检测系统：Win7 安装兼容精简版，Win10/11 安装完整版。
- Win7 下液态玻璃为降级回退（透明/纯色）；Win10/11 完整版保留真实液态玻璃。
- Win7 缺少 WinRT 通知、SMTC 媒体卡片、控制中心蓝牙/Wi-Fi 开关、截图权限等接口，相关功能会不可用或自动降级。
- 原版任务栏美化核心仅支持 Windows 11；Win7 不包含，Win10 使用经典着色模式。
- Electron 音乐宿主（music-runtime）在 Win7 上可能无法启动。
- 仅支持 64 位系统；Win7 仅系统级 DPI 缩放，高分屏/多屏可能发虚。
- 尚未在真实 Windows 7 实机上完成全面验收。
- 不提供任何明示或默示担保。

## 仓库结构

| 路径 | 说明 |
|---|---|
| `src/` | 修改后的客户端源码（来自 `E:\LumeWin7\lume-win7\native-rebuild`） |
| `installer/` | Inno Setup 多系统智能安装脚本（图标待替换） |
| `docs/` | 安装包说明、Win7 移植说明、GitHub 发布草稿 |
| `release-assets/` | 待上传到 GitHub Releases 的安装包（大文件不进入 Git） |
| `LICENSE` / `THIRD-PARTY.md` | AGPL-3.0 许可证与第三方组件清单 |
| `SOURCE-REVISION.txt` | 上游 1.1.6 源码版本与提交号 |
| `RELEASE_NOTES.md` | GitHub Release 说明草稿（含原版与社区修改版出处） |
| `PUBLISH-CHECKLIST.md` | 公开发布前仍需处理的事项 |

## 出处与许可证

- 原版项目：**Lume Desktop**（作者 HloongDev，<https://github.com/HloongDev/Lumedesktop>）
- 主要参考的 Windows 10 社区修改版：**Lume Personal Preview**（Lume Desktop 社区修改版 V7，版本 1.1.5.7，作者 C666249，<https://github.com/C666249/Lume-Personal-Preview>）
- 上游源码版本：见 `SOURCE-REVISION.txt`（commit `a38f30bf86b495d70ab45ba488acd088090ac44e`）
- 本项目修改后的代码按 GNU AGPL-3.0 发布，完整许可见 `LICENSE`。
- 第三方组件许可见 `THIRD-PARTY.md`、`src/licenses/`、各 `NOTICE` / `SOURCES` 文件。
- AGPL-3.0 第 7 条保留商标条款：授权不包括使用 “Lume” 名称、标志和图标的权利，公开分发前必须改成自己的名称和图标。

## 发布前仍需处理

详见 `PUBLISH-CHECKLIST.md`。简要来说：当前安装包和源码里仍带有 “Lume” 名称与图标；Win10/11 完整版还复用了本机 1.1.5 构建的 `LumeMusicHost.exe`、`LumeLauncher.exe` 和 `music-runtime/`。在这些问题处理完之前，本仓库只作为本地整理稿，不应直接公开。