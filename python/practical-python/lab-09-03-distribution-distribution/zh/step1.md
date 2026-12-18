# 创建一个 setup.py 文件

本步骤将使用提供的文件准备一个小型软件包。练习沿用现有项目的 `setup.py` 工作流程。请在全新的实验工作区中操作，并在复制文件前确认 `porty-app` 目录尚不存在。

```bash
cd ~/project
ls
```

如果已有同名项目，请先妥善保留再继续。在全新的工作区中，将 Python 模块放入 `porty` 目录，并将数据文件保留在父目录中。

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

将以下文件保存为 `~/project/porty-app/setup.py`。包查找器会从当前项目中查找 `porty` 等包。

```python
# setup.py
import setuptools

setuptools.setup(
    name="porty",
    version="0.0.1",
    author="Your Name",
    author_email="you@example.com",
    description="Practical Python Code",
    packages=setuptools.find_packages(),
)
```
