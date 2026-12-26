# Win7Desk（暂定名）— Lume 1.1.6 的 Windows 7 源码移植版

> 本地发布仓库，当前尚未发布到 GitHub，也尚未完成公开发布前的改名与换图标。
> 非官方项目，与 Lume 原作者及官方没有任何关系，不代表官方发布。

本项目把 Lume 1.1.6 尽量移植到 Windows 7 SP1 64 位。当前仓库用于保存修改后的完整对应源码、安装脚本、说明文档和待上传到 GitHub Releases 的安装包。

## 支持系统

- Windows 7 SP1 64 位：主要目标，需要 WebView2 Runtime 109 版。
- Windows 10 / 11 64 位：智能安装包会自动识别并安装完整版；日常使用建议优先选择官方 Lume。

## 当前功能与限制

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
| `PUBLISH-CHECKLIST.md` | 公开发布前仍需处理的事项 |

## 上游与许可证

- 上游项目：<https://github.com/HloongDev/Lumedesktop>
- 上游源码版本：见 `SOURCE-REVISION.txt`（commit `a38f30bf86b495d70ab45ba488acd088090ac44e`）
- 本项目修改后的代码按 GNU AGPL-3.0 发布，完整许可见 `LICENSE`。
- 第三方组件许可见 `THIRD-PARTY.md`、`src/licenses/`、各 `NOTICE` / `SOURCES` 文件。
- AGPL-3.0 第 7 条保留商标条款：授权不包括使用 “Lume” 名称、标志和图标的权利，公开分发前必须改成自己的名称和图标。

## 发布前仍需处理

详见 `PUBLISH-CHECKLIST.md`。简要来说：当前安装包和源码里仍带有 “Lume” 名称与图标；Win10/11 完整版还复用了本机 1.1.5 构建的 `LumeMusicHost.exe`、`LumeLauncher.exe` 和 `music-runtime/`。在这些问题处理完之前，本仓库只作为本地整理稿，不应直接公开。