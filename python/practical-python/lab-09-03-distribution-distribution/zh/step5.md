# 说明

本步骤会在源代码树之外检查已安装的副本。否则，Python 可能会优先找到本地源代码目录。

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

查找位于 `porty-env` 下、以 `porty/stock.py` 结尾的路径。此示例仅使用纯 Python。额外依赖和编译扩展可能需要其他构建工具。
