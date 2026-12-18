# Using Dynamic Imports

In this step, you will load a formatter module only when requested. Remove the three imports below `TableFormatter` in `structly/tableformat/formatter.py`. Leave the registry and the mixins in place. Save and test before changing the factory.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

Expect `RuntimeError: Unknown format text`. The registry is empty because no formatter subclass has been created yet. Replace `create_formatter` with this function.

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    if name not in ('text', 'csv', 'html'):
        raise ValueError('Unknown format %s' % name)
    if name not in TableFormatter._formats:
        __import__(f'{__package__}.formats.{name}')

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

The first check limits the allowed module names. For a supported name missing from the registry, `__import__` loads the corresponding module and its class definition triggers registration. Save and check the keys in a fresh process.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

Expect `[]` before the call, the stock row, and then `['text']`. If the first list already contains names, check for leftover imports. Run the command in a fresh process because clearing the registry alone does not reload modules cached in `sys.modules`.
