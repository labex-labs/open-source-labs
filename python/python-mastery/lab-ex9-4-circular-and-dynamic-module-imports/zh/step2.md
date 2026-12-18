# 探究循环导入

本步骤将重现循环导入并恢复正确的导入顺序。在 `~/project/structly` 目录中运行命令。直接导入 `tableformat` 包，以便独立测试它，而不依赖外层包或作品集数据文件。

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

预期得到包含 `IBM`、`50` 和 `91.1` 的一行输出。在 WebIDE 中打开 `structly/tableformat/formatter.py`，将下面三行移到 `abc` 导入语句之后的紧接位置。删除它们原来的位置并保存文件。

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

重新运行测试以启动一个全新的解释器。

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

预期出现提及 `TableFormatter` 和“部分初始化模块”的 `ImportError`。Python 已经为 `formatter.py` 创建了模块对象，但当 `text.py` 尝试导入基类时，模块执行还没有运行到类定义。

将这三行移回完整的 `TableFormatter` 类之后、`class ColumnFormatMixin` 之前。保存并再次运行相同命令。看到股票数据行重新出现后即可继续。
