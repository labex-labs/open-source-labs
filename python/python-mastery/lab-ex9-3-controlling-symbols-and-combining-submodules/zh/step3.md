# 从包中导出所有内容

本步骤将用 `__all__` 指定从 `structly` 执行通配符导入时可用的名称。借助 `__all__`，可以控制 `import *` 实际导入的符号；`from structly import *` 会使用 `__init__.py` 中定义的规则。

在 Python 中，良好的包组织有助于有效管理代码。现在，我们将进一步整理包结构，定义包级别导出的符号。导出符号是指让其他代码或包的使用者能够访问特定函数、类或变量。

## 在包中添加 `__all__`

使用 `from structly import *`（也就是 `import *`）时，可以通过 `__init__.py` 中的 `__all__` 列表精确控制哪些符号可用。若文件不存在，可使用 `touch` 创建。`__all__` 列表还明确记录了希望公开的符号。`__all__` 列表还明确记录了希望公开的符号。

```bash
touch ~/project/structly/__init__.py
```

打开 `__init__.py` 并添加 `__all__` 列表。按符号来源模块 `structure`、`reader` 和 `tableformat` 对名称分组。

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *

# Define what symbols are exported when using "from structly import *"
__all__ = ['Structure',  # from structure
           'read_csv_as_instances', 'read_csv_as_dicts',  # from reader
           'create_formatter', 'print_table']  # from tableformat
```

添加代码后保存文件并退出编辑器。

## 理解 `import *`

大多数 Python 代码通常不建议使用 `from module import *` 这种 `import *` 写法，原因包括：

- 它可能把意料之外的符号引入当前命名空间，导致名称冲突。
- 符号来源不明确，使代码更难理解和维护。
- 可能出现名称遮蔽，即本地变量或函数与其他模块中的同名符号相互覆盖，造成意料之外的行为。

不过，以下场景使用 `import *` 可能合适：

- 对于设计为整体使用的包，它能便于一次访问所需符号。
- 包通过 `__all__` 定义清晰接口时，可以控制导出内容，让通配符导入更安全。
- 在 Python REPL 等交互环境中，一次导入所有名称会比较方便。

## 测试通配符导入

为了验证能否一次导入所有符号，再创建一个测试文件。使用 `touch` 创建文件，或在命令行中通过 `cd` 切换到项目目录后操作。

```bash
touch ~/project/test_import_all.py
```

打开 `test_import_all.py`，加入下列内容。代码会从 `structly` 导入所有符号，然后检查其中几个重要名称是否可用。

```python
# Test importing everything at once

from structly import *

# Try using the imported symbols
print(f"Structure symbol is available: {Structure is not None}")
print(f"read_csv_as_instances symbol is available: {read_csv_as_instances is not None}")
print(f"create_formatter symbol is available: {create_formatter is not None}")
print(f"print_table symbol is available: {print_table is not None}")

print("All symbols successfully imported!")
```

保存并退出文件。切换到项目目录并运行脚本。

```bash
cd ~/project
python3 test_import_all.py
```

如果设置正确，你将看到所有符号均成功导入的确认信息。
