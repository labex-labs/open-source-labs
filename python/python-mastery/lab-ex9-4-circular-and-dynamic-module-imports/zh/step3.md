# 实现子类注册

本步骤将用格式化器类字典替换选择逻辑。先在一个新进程中检查模块名称。

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

预期依次看到 `tableformat.formats.text` 和 `text`。在 `structly/tableformat/formatter.py` 中，只替换 `TableFormatter` 类。暂时保留下面的三个导入。

```python
class TableFormatter(ABC):
    _formats = {}

    def __init_subclass__(cls):
        super().__init_subclass__()
        name = cls.__module__.split('.')[-1]
        if cls.__module__.startswith(f'{__package__}.formats.'):
            TableFormatter._formats[name] = cls

    @abstractmethod
    def headings(self, headers):
        pass

    @abstractmethod
    def row(self, rowdata):
        pass
```

定义子类时，Python 会调用 `__init_subclass__`。使用模块名的最后一个部分作为键。模块名检查会排除此文件中混入类创建的临时子类。

将现有 `create_formatter` 函数替换为以下版本并保存。

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    formatter_cls = TableFormatter._formats.get(name)
    if not formatter_cls:
        raise RuntimeError('Unknown format %s' % name)

    if column_formats:
        class formatter_cls(ColumnFormatMixin, formatter_cls):
            formats = column_formats

    if upper_headers:
        class formatter_cls(UpperHeadersMixin, formatter_cls):
            pass

    return formatter_cls()
```

检查已注册的名称并测试一行输出。

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

查找 `['csv', 'html', 'text']`，后面应接着出现股票数据行。由于基类下面仍保留三个导入，三个模块依旧会在启动时全部加载。
