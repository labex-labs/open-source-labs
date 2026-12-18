# 创建 MANIFEST.in

本步骤会将两个 CSV 文件纳入源代码归档。在 `~/project/porty-app` 中创建 `MANIFEST.in`，与 `setup.py` 放在同一目录，并写入以下这一行。

```text
include *.csv
```

此模式会将项目根目录中的 CSV 文件包含在源代码发行版中，但不会将它们安装成可导入的 Python 模块。
