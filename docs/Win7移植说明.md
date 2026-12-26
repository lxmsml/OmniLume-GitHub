# Lume 1.1.6 Windows 7 源码级移植说明

## 位置

- 源码工作树（改动只在这里，原版 1.1.6 源码未动）：`E:\LumeWin7\lume-win7\native-rebuild`
- 构建目录：`E:\LumeWin7\build-win7`
- Win7 兼容版运行目录：`E:\LumeWin7嫁接版\Lume-Win7版`
- Win10/11 完整版运行目录（真实液态玻璃 + 完整运行时）：`E:\LumeWin7嫁接版\Lume-Win10-11完整版`
- 多系统智能安装包：`E:\LumeWin7嫁接版\Lume-智能安装包.exe`（Inno Setup 6.7.4 制作，自动检测 Windows 版本：Win7 装兼容精简版，Win10/Win11 装完整版；带桌面/开始菜单快捷方式和卸载项）
- 构建日志：`E:\LumeWin7\logs\build-win7.log`
- 原装 1.1.5 副本：`E:\LumeWin7\app-original-1.1.5`，正在使用的原版在 `G:\Apps\lume`（未修改、未停止）

## 构建方式

```bat
E:\LumeWin7\do_build_win7.bat
```

工具链：`E:\Tools\VS2022BuildTools`（MSVC 14.44 + Windows SDK 10.0.26100 + CMake + Ninja）。
配置目标为 `_WIN32_WINNT=0x0601`、`WINVER=0x0601`，并全局强制包含兼容头 `platform/windows/lume_win7_compat.h`。

## 主要改动

1. 17 个 CMake 文件把 `0x0A00` 改为 `0x0601`；顶层 CMakeLists 增加 `LUME_TARGET_WIN7=1` 与 `/FI lume_win7_compat.h`。
2. 新增兼容层：
   - `platform/windows/lume_win7_compat.h` / `.cpp`：运行时 `GetProcAddress` 探测 Win8/10+/WinRT API，存在则调真 API，缺失则回退到 Win7 实现（DPI、DComp、打包查询、BCryptHash、WinRT 字符串/激活桩、GetSystemTimePreciseAsFileTime、GetUserDefaultGeoName）。
   - `platform/windows/lume_win7_link_shims.cpp`：接管 C++/WinRT 通过 `/alternatename` 直接引用的 `RoGetActivationFactory` / `RoOriginateLanguageException` / `GetSystemTimePreciseAsFileTime`，避免静态导入 Win8+ API。
3. 源码级小改动（仅工作树）：
   - `core/weather/weather_location.cpp`：`near` 变量改名（避开 `near` 宏）。
   - `platform/windows/organizer/organizer_icon_client.cpp`、`folia_music_runtime.cpp`、`minimize_animation/minimize_animation_runtime.cpp`、`taskbar/taskbar_core_process.cpp`：创建进程时先试 `PROC_THREAD_ATTRIBUTE_JOB_LIST`，失败则用“挂起创建 + `AssignProcessToJobObject` + 恢复”方式。
   - `platform/windows/dynamic_island/notification_display_policy.h`：`QUNS_APP` 改为按值比较，消除 Win7 SDK 枚举缺失导致的 C4063 编译错误。
   - `platform/windows/dynamic_island/notification_receiver.cpp`：`UserNotification` 使用完全限定名，避免与全局声明二义。
   - `platform/windows/weather/weather_backend.cpp`：地理位置默认名改调 `LumeCompatGetUserDefaultGeoName`。
   - `platform/windows/minimize_animation/CMakeLists.txt`：让独立构建的 `LumeMinimizeHook` / `LumeMinimizeHost` 也编入兼容层并链接 `bcrypt`。
4. `platform/windows/material/build-material.ps1`：改为编译 Win7 降级版 `LumeGlass.dll`（`lume_glass_win7_stub.cpp`，仅保留 5 个 C ABI 导出，Attach 返回 0，让界面走透明/纯色回退渲染）；原脚本备份为 `build-material.full.ps1`。

## 产物导入表核对（dumpbin /imports）

- `LumeShell.exe`、`LumeGlass.dll`、`LumeIconHost.exe`、`LumeMinimizeHost32/64.exe`、`LumeMinimizeHook32/64.dll`：已无 `api-ms-win-core-winrt-*`、`shcore`、`GetDpiFor*`、`SetProcessDpiAwarenessContext`、`DCompositionCreateDevice`、`GetSystemTimePreciseAsFileTime`、`GetUserDefaultGeoName` 等 Win8+/WinRT 静态导入。
- 仅剩 Win7 自带（或 SP1/平台更新后提供）的系统 DLL。

## 已知限制（重要）

1. **本机没有 Windows 7 实机/虚拟机，未做 Win7 实机运行验收**；当前仅完成源码移植、全量编译和导入表审查。移植版未在本机启动过（避免与原版 Lume 的单实例/设置/桌面挂件互相干扰）。
2. **液态玻璃模块已被降级**：原 `LumeGlass.dll` 依赖 WinRT `Windows.Graphics.Capture`、DirectComposition、DXGI 合成交换链；Win7 上不存在，现替换为返回“不支持”的桩，界面会走透明/纯色回退。要恢复液态玻璃需在 Win7 上另写 GDI/D2D 软件模糊实现，工作量较大。
3. **WinRT 功能在 Win7 上不可用或自动退化**：系统媒体控制（SMTC 媒体卡片）、系统通知监听/读取、控制中心蓝牙/Wi-Fi 开关、截图捕获权限、应用商店更新检查、天气的打包权限等；桩会让这些接口返回失败，但个别代码路径是否完全安全降级还需在 Win7 上实测确认。
4. **配件兼容性**：`taskbar-runtime`（原版 TranslucentTB Win11 核心）未放进 `release-win7`；`music-runtime`（Electron）和 `LumeLauncher.exe` 是原版 1.1.5 的二进制，现代 Electron 通常不支持 Win7，需要 Win7 上测试，若不可用需换旧版 Electron 或改用本地播放器。
5. **WebView2**：Win7 需安装支持 Win7 的 WebView2 Runtime（109 版，Microsoft Edge WebView2 最后支持 Win7 的版本）；`WebView2Loader.dll` 已保留。
6. 界面资源 `ui` 为只读构建产物；部分依赖 WebView2 新特性的页面在旧运行时可能表现不同。

## 名称与授权

Lume 为 AGPL 修改版分发时需更换名称/图标（原项目名与图标不在授权内）；当前 `release-win7` 仍沿用 `LumeShell.exe` 等文件名，仅作本机自用测试，若要对外分发请先改名并查看 `licenses` 与 `LumeGlass.NOTICE`。