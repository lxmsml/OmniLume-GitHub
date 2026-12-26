# 公开发布前检查清单

当前状态：本地 Git 仓库已建立，可以离线提交；尚未登录 GitHub，尚未公开发布。

## 必须先完成

- [ ] **改名、换安装后图标**：AGPL-3.0 第 7 条保留商标条款，授权不包括使用 “Lume” 名称、标志和图标的权利。原项目说明要求分发修改版时使用自己的名称和图标；当前按用户要求暂用 `OmniLume` 作为本地仓库名，公开前需要确认是否获得商标授权，或改成不含 “Lume” 的产品名，仅在出处说明中提及 Lume。安装程序图标已替换为自制 `installer/omnilume.ico`；安装后的程序、快捷方式、窗口标题和托盘图标仍使用原 Lume 名称与图标，公开前还需要替换并重新构建。
- [ ] **重新编译安装包**：当前 `release-assets/v1.0.0/Lume-智能安装包.exe` 已重新编译并更新安装包图标，但仍保留原 Lume 名称、安装后图标和 1.1.5 运行文件；可作为内部/私有草稿，公开前不能直接作为最终 Release 资产。
- [ ] **核对 Win10/11 完整版里的 1.1.5 二进制**：`LumeMusicHost.exe`、`LumeLauncher.exe`、`music-runtime/` 来自本机已安装的 1.1.5，不是 1.1.6 源码重新构建。公开前应改用 1.1.6 源码构建，或一并提供对应版本源码；更保守的做法是只发布 Win7 兼容版 + 源码。
- [ ] **保留全部许可文件**：`LICENSE`、`THIRD-PARTY.md`、`src/licenses/`、`LumeGlass.NOTICE`、`LumeMinimize.NOTICE.md`、`LumeMinimize.SOURCES.md`、`WidgetUI-LICENSE.txt`、`WidgetUI-SOURCES.md`、`WebView2-*`、`taskbar-runtime` 下的许可文件等，打包和 Release 资产都不能删。
- [ ] **README 不加额外限制**：不要写“禁止商用”“禁止二次修改”等 AGPL 不允许的限制；可以保留署名、许可证、不得冒充官方、不得使用原商标等说明。

## 发布操作

1. 完成改名和换图标后，重新构建安装包，按版本放进 `release-assets/vX.Y.Z/` 并更新 `SHA256SUMS.txt`。
2. 在 GitHub Desktop 登录 GitHub 账号（当前网络注册页被 DataDome 403 拦截，需换网络或手机端注册）。
3. 在 GitHub Desktop 中用 “Publish repository” 把本仓库推送到 GitHub；本地暂定仓库名为 `OmniLume`。公开前如需降低商标风险，可再改成不含 “Lume” 的仓库名，Lume 只保留在出处说明中。
4. 在 GitHub 网页端或 GitHub Desktop 中创建 Release（建议标签 `v1.0.0`）。
5. 把对应版本 `release-assets/vX.Y.Z/` 下的安装包作为 Release 附件上传（GitHub Release 单附件上限 2 GB，不要 `git add` 进普通仓库）。
6. Release 说明可基于 `RELEASE_NOTES.md`，写明：原版 Lume Desktop 与主要借鉴的 Lume Personal Preview 出处、支持系统、Win7 限制、需要 WebView2 109、非官方声明和 SHA-256 校验值。