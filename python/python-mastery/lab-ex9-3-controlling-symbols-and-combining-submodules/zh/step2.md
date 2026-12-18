# 使用 `__all__` 控制导出的符号

本步骤将为三个模块声明公开名称，并从包中重新导出这些名称。

## 什么是 `__all__`？

模块定义 `__all__` 后，通配符导入会使用列表中列出的名称。通过设置 `__all__` 可控制通配符导入；`__all__` 不会阻止显式导入其他名称。

## 修改各个子模块

在 WebIDE 中，在每个现有文件靠近顶部的位置添加一项声明。保留文件原有导入和定义。在 `structly/structure.py` 中导出基类。

```python
__all__ = ['Structure']
```

在 `structly/reader.py` 中导出该文件定义的两个读取函数。列出不存在的名称会导致通配符导入失败。

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

在 `structly/tableformat.py` 中导出格式化器工厂和打印函数。

```python
__all__ = ['create_formatter', 'print_table']
```

## 在 `__init__.py` 中统一导入

将以下内容保存到包初始化文件 `structly/__init__.py`。开头的点表示从当前包内的模块导入。

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## 测试修改

创建 `~/project/test_structly.py` 并写入以下代码。

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

在终端运行测试。

```bash
cd ~/project
python3 test_structly.py
```

预期输出为 `Successfully imported all required symbols!`。如果缺少某个名称，请对照声明和提供文件中的函数名称。
