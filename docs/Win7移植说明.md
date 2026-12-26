# OmniLume Windows 7 源码级兼容移植说明

## 源码与补丁

- 原版 1.1.6 源码快照：仓库 `src/`（对应 `Lume Desktop 1.1.6`，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`）
- Win7 兼容改造补丁：`patches/win7-compat.patch`
- 应用方式：在仓库根目录执行 `git apply patches/win7-compat.patch`，再进入 `src/` 按 `BUILDING.md` 构建。
- 本机构建目录：`E:\LumeWin7\build-win7`
- Win7 运行目录：`E:\LumeWin7嫁接版\Lume-Win7版`
- Win10/11 运行目录：`E:\LumeWin7嫁接版\Lume-Win10-11完整版`
- 多系统安装包：`E:\LumeWin7嫁接版\OmniLume-Setup.exe`
- Win7 独立安装包：`E:\LumeWin7嫁接版\OmniLume-Win7-Setup.exe`

## 1.1.6 文件统一情况

Win7 兼容目录中以下文件均已统一到 1.1.6：

- `LumeShell.exe`、`LumeIconHost.exe`：由 `src/` 应用 `win7-compat.patch` 后编译。
- `LumeLauncher.exe`、`LumeMusicHost.exe`：由同一 Win7 源码重新编译（不再使用 1.1.5 二进制）。
- `music-runtime/`、`music-runtime.json`：来自官方 Lume Desktop 1.1.6 发布包。
- `LumeGlass.dll`：Win7 降级桩，仅保留 C ABI 导出，界面走透明/纯色回退。
- `ui/`：随 Win7 源码打包；`ui-integrity.stamp` 已放入运行目录。

安装后的 `LumeShell.exe`、`LumeLauncher.exe`、`LumeMusicHost.exe`、`LumeIconHost.exe`、`LumeMinimizeHost32/64.exe` 已写入 OmniLume 图标与版本元数据。

## 构建方式

```bat
cd <仓库根目录>
git apply patches/win7-compat.patch
chcp 65001
cd src
cmake --preset windows-release
cmake --build --preset windows-release
```

工具链：Visual Studio 2022 Build Tools（MSVC 14.44 + Windows SDK 10.0.26100 + CMake + Ninja）。
配置目标为 `_WIN32_WINNT=0x0601`、`WINVER=0x0601`，并全局强制包含兼容头 `platform/windows/lume_win7_compat.h`。

## 主要改动（见补丁）

1. 多个 CMake 文件把 `0x0A00` 改为 `0x0601`；顶层 CMakeLists 增加 `LUME_TARGET_WIN7=1` 与 `/FI lume_win7_compat.h`。
2. 新增兼容层：
   - `platform/windows/lume_win7_compat.h` / `.cpp`：运行时 `GetProcAddress` 探测 Win8/10+/WinRT API，存在则调用真 API，缺失则回退到 Win7 实现（DPI、DComp、打包查询、BCryptHash、WinRT 字符串/激活桩、GetSystemTimePreciseAsFileTime、GetUserDefaultGeoName）。
   - `platform/windows/lume_win7_link_shims.cpp`：接管 C++/WinRT 直接引用的 Win8+ API。
3. 源码级小改动：天气 `near` 变量改名、进程创建改用挂起创建并分配到 Job 再恢复、通知策略枚举比较、通知接收器类型限定名等。
4. `platform/windows/material/build-material.ps1` 改为编译 Win7 降级版 `LumeGlass.dll`（`lume_glass_win7_stub.cpp`）。

## 产物导入表核对

- `LumeShell.exe`、`LumeGlass.dll`、`LumeIconHost.exe`、`LumeMinimizeHost32/64.exe`、`LumeMinimizeHook32/64.dll` 已移除 `api-ms-win-core-winrt-*`、`shcore`、`GetDpiFor*`、`SetProcessDpiAwarenessContext`、`DCompositionCreateDevice` 等 Win8+/WinRT 静态导入。
- 仅依赖 Win7 自带或 SP1/平台更新后提供的系统 DLL。

## 已知限制

1. 本机没有 Windows 7 实机/虚拟机，未做 Win7 实机运行验收；仅完成源码移植、全量编译和导入表审查。
2. 液态玻璃模块降级为透明/纯色回退，不具备原版真实玻璃效果。
3. WinRT 通知、SMTC 媒体卡片、控制中心蓝牙/Wi-Fi 开关、截图捕获权限、系统更新检查等在 Win7 上不可用或自动降级；个别代码路径的降级安全性仍需在 Win7 上实测。
4. `taskbar-runtime` 仅支持 Win11，不包含在 Win7 兼容版中；Electron 音乐运行时在 Win7 上可能受系统兼容性限制。
5. Win7 需安装 WebView2 Runtime 109 版；界面资源 `ui` 为构建产物，部分页面表现可能受旧运行时影响。

## 名称与授权

原项目按 AGPL-3.0 第 7 条保留商标条款。本项目发布名称为 **OmniLume**，安装程序及程序图标已替换为自制图标；Lume 名称仅用于出处署名与上游兼容文件名。