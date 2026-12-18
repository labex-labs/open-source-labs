# 第 2 步解答


在现有模块中添加以下声明，并保留原有实现。


在结构模块中公开 `Structure`：

```python
# structly/structure.py
__all__ = ['Structure']
```


在读取器模块中公开本文件实际定义的两个读取函数：

```python
# structly/reader.py
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```


在表格格式模块中公开工厂函数和打印函数：

```python
# structly/tableformat.py
__all__ = ['create_formatter', 'print_table']
```


在包初始化文件中重新导出这些名称：

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```
