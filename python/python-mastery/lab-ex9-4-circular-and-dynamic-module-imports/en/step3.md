# Implementing Subclass Registration

In this step, you will replace the selection logic with a dictionary of formatter classes. Inspect the module name from a new process.

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

Expect `tableformat.formats.text` and then `text`. In `structly/tableformat/formatter.py`, replace only the `TableFormatter` class. Keep the three imports below it for now.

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

Python calls `__init_subclass__` when a subclass is defined. Use the final component of its module name as the key. The module check excludes temporary subclasses created by the mixins in this file.

Replace the existing `create_formatter` function with this version and save.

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

Inspect the registered names and test a row.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

Look for `['csv', 'html', 'text']` followed by the stock row. All three modules still load at startup because the imports below the base class are still present.
