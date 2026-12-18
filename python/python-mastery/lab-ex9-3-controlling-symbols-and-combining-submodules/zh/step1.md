# 理解包导入的复杂性

本步骤将在 WebIDE 中检查提供的 `structly` 包，并查看 `structly` 包中的模块和文件。`structly` 是本实验的待整理包。随着 Python 包逐渐增多，你会发现导入模块可能变得复杂而冗长，使代码更难阅读和编写。我们将检查这种情况，并了解如何简化导入。

## 当前的导入结构

先打开终端，然后使用 `cd` 命令切换到项目目录。

```bash
cd ~/project
```

接着使用 `ls -la` 检查 `structly` 包的当前结构。

```bash
ls -la structly
```

你会看到包中有多个 Python 模块，包含可供代码使用的函数和类。但要使用这些功能，目前需要写较长的导入语句，例如：

```python
from structly.structure import Structure
from structly.reader import read_csv_as_instances
from structly.tableformat import create_formatter, print_table
```

这些较长的导入路径不易编写，也会降低代码的可读性。接下来，我们会整理包结构，让导入语句更简洁。

查看包中的 `__init__.py` 文件。导入 Python 包时会执行这个特殊文件 `__init__.py`，它可以用于初始化包并设置所需的导入。

```bash
cat structly/__init__.py
```

该文件可能为空，或只包含少量代码。接下来将修改 `__init__.py` 来简化导入语句。

## 目标

本实验完成后，我们希望能使用更简单的导入语句，而不是前面看到的长路径：

```python
from structly import Structure, read_csv_as_instances, create_formatter, print_table
```

甚至也可以使用：

```python
from structly import *
```

这样的导入语句能使代码更简洁、易于使用，也能减少编写和维护代码所需的工作。
