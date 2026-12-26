# Release 附件目录

本目录用于放置待上传到 GitHub Releases 的大文件，例如安装包 `.exe`。

- 这些大文件已通过 `.gitignore` 排除，不会进入普通 Git 仓库（GitHub 单文件限制 100 MB）。
- 当前本地已放置：`Lume-智能安装包.exe`（改名前的构建，仅作整理留存，不能直接公开发布）。
- `SHA256SUMS.txt` 记录当前安装包的 SHA-256，可随 Release 一起上传。

GitHub Release 单个附件上限为 2 GB，上传前请先完成 `PUBLISH-CHECKLIST.md` 中的改名、换图标和重新构建。