# 公开发布检查清单

当前状态：v1.0.0 构建与本地验证完成，准备发布到 GitHub Releases。

## 已完成

- [x] **发布名称改为 OmniLume**：按用户要求保留 LUME 四个字母并加前缀；安装程序产品名、发布者、安装目录、开始菜单/桌面快捷方式、卸载项名称均已改为 OmniLume。
- [x] **安装后图标替换**：安装程序使用自制 `installer/omnilume.ico`；`LumeShell.exe`、`LumeLauncher.exe`、`LumeMusicHost.exe`、`LumeIconHost.exe`、`LumeMinimizeHost32/64.exe` 及快捷方式均使用同一套 OmniLume 图标；`Assets/` 三种尺寸 PNG 同步替换。
- [x] **Win10/11 完整版统一为 1.1.6**：运行目录来自官方 Lume Desktop 1.1.6 发布包，`LumeShell.exe`、`LumeLauncher.exe`、`LumeMusicHost.exe`、`music-runtime/`、`ui/`、`ui-recovery/`、`taskbar-runtime/` 等全部为 1.1.6，不再混用 1.1.5.7 文件。
- [x] **Win7 兼容版统一为 1.1.6**：`LumeLauncher.exe`、`LumeMusicHost.exe` 用 1.1.6 源码加 `patches/win7-compat.patch` 重新编译；`music-runtime/` 与 `music-runtime.json` 更新为官方 1.1.6。
- [x] **源码对应关系**：仓库 `src/` 保留原版 Lume Desktop 1.1.6 源码快照；Win7 改造以 `patches/win7-compat.patch` 独立保存并可干净应用；`installer/apply-branding.ps1` 记录了图标与版本信息替换步骤。
- [x] **安装包重编译与验证**：`OmniLume-Setup.exe` 与 `OmniLume-Win7-Setup.exe` 已重新编译；分别静默安装到临时目录、检查版本/图标/文件数、再静默卸载，均通过。
- [x] **保留全部许可文件**：安装包内保留 `LICENSE` 相关说明、`THIRD-PARTY.md`、`licenses/`、各 `NOTICE` / `SOURCES` 文件。
- [x] **README / Release 说明**：未加入“禁止商用”“禁止二次修改”等与 AGPL-3.0 冲突的限制；已写明原版与社区修改版出处、非官方声明、支持系统、已知限制和 SHA-256。

## 发布操作

1. 提交并推送本仓库 `main` 到 `https://github.com/lxmsml/OmniLume-GitHub`，将仓库设为公开。
2. 创建标签 `v1.0.0` 和 Release，标题为 `OmniLume v1.0.0`。
3. 上传 `release-assets/v1.0.0/OmniLume-Setup.exe`、`OmniLume-Win7-Setup.exe` 与 `SHA256SUMS.txt`。
4. Release 正文使用 `RELEASE_NOTES.md`。
5. 不把安装包提交到普通 Git 历史；安装包只作为 Release 附件。