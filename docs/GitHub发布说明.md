# GitHub 发布说明（OmniLume v1.0.0）

## 发布结论

- 发布名称已改为 **OmniLume**（保留 LUME 四个字母并加前缀），安装程序与安装后程序/快捷方式图标已统一替换为自制 `omnilume.ico`。
- Win10/11 完整版已改用官方 Lume Desktop 1.1.6 发布文件和 1.1.6 源码，不再包含本机 1.1.5.7 的 `LumeLauncher.exe`、`LumeMusicHost.exe`、`music-runtime/`。
- Win7 兼容版的启动器、音乐宿主与 `music-runtime/` 已统一为 1.1.6，用于 Win7 平台的改造保存在 `patches/win7-compat.patch`。
- 两个安装包已通过静默安装、文件/版本检查与静默卸载回环测试，可以发布到 GitHub Releases。

## Release 附件

- `OmniLume-Setup.exe`
  - 188,644,033 字节（约 179.90 MiB）
  - SHA-256：`896A852B6FD86082A200EFE5CA2E5F4A4DCB81B34A33A63AFF153CF4D00298D9`
- `OmniLume-Win7-Setup.exe`
  - 82,242,682 字节（约 78.43 MiB）
  - SHA-256：`438B0FA23670FF8267A783C22FB446C2608A1768BED2B53F0B3B7F9030BB42A6`
- `SHA256SUMS.txt`

## 发布说明要点

- 非官方项目；原版项目为 **Lume Desktop**（1.1.6，commit `a38f30bf86b495d70ab45ba488acd088090ac44e`）。
- 主要参考的社区修改版为 **Lume Personal Preview（Lume Desktop 社区修改版 V7，1.1.5.7）**；本项目在 Win7 兼容移植与多插件整合方案上主要借鉴了该版本，运行目录中已不再包含其 1.1.5.7 二进制。
- 支持 Windows 7 SP1 / 10 / 11 64 位；Win7 需要 WebView2 109，液态玻璃降级，部分 WinRT 功能不可用或自动降级。
- 默认安装目录为 `C:\Program Files\OmniLume`；Win7 独立安装包默认目录为 `C:\Program Files\OmniLume-Win7`。
- 许可证为 GNU AGPL-3.0；第三方组件许可见仓库 `THIRD-PARTY.md`、`src/licenses/` 与安装目录内的 `NOTICE` / `SOURCES` 文件。
- 不附加“禁止商用”“禁止修改”等与 AGPL-3.0 冲突的限制。

## 发布步骤

1. 提交并推送 `main` 到 `https://github.com/lxmsml/OmniLume-GitHub`。
2. 将仓库设置为公开（Release 附件为公开可见）。
3. 以 tag `v1.0.0` 创建 Release，标题 `OmniLume v1.0.0`，正文使用 `RELEASE_NOTES.md`。
4. 上传 `release-assets/v1.0.0/` 下的两个安装包与 `SHA256SUMS.txt`。