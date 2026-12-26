# 安装脚本说明

- `lume-multios.iss`：OmniLume 多系统智能安装包脚本（自动检测 Win7 / Win10 / Win11）。
- `lume-win7.iss`：OmniLume Win7 兼容版独立安装包脚本。
- `omnilume-icon.png`：OmniLume 自绘液态玻璃图标源图。
- `omnilume.ico`：由 `make-icon.ps1` 生成的 256/128/64/48/32/16 多尺寸 Windows 图标。
- `assets/`：由源图生成的通知/应用 Assets 三种尺寸 PNG。
- `apply-branding.ps1`：把图标与 `CompanyName=OmniLume`、`ProductName=OmniLume` 等版本信息写入运行目录中的程序。

## 当前命名

- 产品名：`OmniLume`（保留 LUME 四个字母并加前缀）
- 发布者：`OmniLume`
- 多系统安装包默认目录：`C:\Program Files\OmniLume`
- Win7 独立安装包默认目录：`C:\Program Files\OmniLume-Win7`
- 输出文件：`OmniLume-Setup.exe`、`OmniLume-Win7-Setup.exe`

## 构建步骤

```powershell
# 1. 为运行目录写入 OmniLume 图标和版本信息
.\apply-branding.ps1 -Directory 'E:\LumeWin7嫁接版\Lume-Win10-11完整版','E:\LumeWin7嫁接版\Lume-Win7版'

# 2. 编译多系统安装包与 Win7 独立安装包
& 'E:\Tools\InnoSetup\ISCC.exe' .\lume-multios.iss
& 'E:\Tools\InnoSetup\ISCC.exe' .\lume-win7.iss
```

`apply-branding.ps1` 默认使用仓库内的 `tools/rcedit-x64.exe`，也可通过 `-RceditPath` 指定其他路径。