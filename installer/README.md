# 安装脚本说明

- `lume-multios.iss`：多系统智能安装包脚本（自动检测 Win7 / Win10 / Win11）。
- `lume-win7.iss`：Win7 兼容版单独安装脚本。

公开分发前需要：

1. 把脚本中的产品名、目录名、快捷方式名等 “Lume” 字样改成自己的名称。
2. 安装程序图标已改用自制 `omnilume.ico`（由 `omnilume-icon.png` 经 `make-icon.ps1` 生成）；安装后的程序/快捷方式图标保持原样，不在本次修改范围内。
3. 重新编译并测试三个系统分支。