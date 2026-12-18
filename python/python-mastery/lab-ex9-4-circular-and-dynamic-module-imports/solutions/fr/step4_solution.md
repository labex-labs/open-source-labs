# Solution de l’étape 4

Supprimez les trois importations statiques des formateurs, conservez le mécanisme d’enregistrement et les deux mixins, puis remplacez la fonction de fabrique dans `structly/tableformat/formatter.py`.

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

Testez dans un nouveau processus Python. Après l’appel, seul `text` doit apparaître.

```bash
cd ~/project/structly
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text'); print(sorted(TableFormatter._formats))"
```
