# 理解导入问题

本步骤将追踪一个 Python 包的依赖关系。在 WebIDE 中打开终端，并从项目根目录检查文件。`structly` 目录中包含 `tableformat` 包。

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

在 `formatter.py` 中找到 `class TableFormatter(ABC)`，以及该类下面的三个导入语句。混入类也定义在同一文件中。在 `formats/text.py` 中找到从父模块导入 `TableFormatter` 的语句。

```python
from ..formatter import TableFormatter
```

文本格式化器在 Python 定义子类时需要基类已经存在。如果父模块在定义该类之前就尝试加载文本格式化器，会发生什么？
