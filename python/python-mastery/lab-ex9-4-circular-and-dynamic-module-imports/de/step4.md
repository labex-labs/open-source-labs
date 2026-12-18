# Dynamische Importe verwenden

In diesem Schritt lädst du ein Formatierermodul erst dann, wenn es angefordert wird. Entferne die drei Importe unterhalb von `TableFormatter` in `structly/tableformat/formatter.py`. Lass den Registrierungsmechanismus und die Mixins bestehen. Speichere die Datei und teste sie, bevor du die Factory änderst.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

Erwarte `RuntimeError: Unknown format text`. Das Register ist leer, weil noch keine Formatierer-Unterklasse erstellt wurde. Ersetze `create_formatter` durch diese Funktion.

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

Die erste Prüfung begrenzt die zulässigen Modulnamen. Wenn ein unterstütztes Format noch nicht registriert ist, lädt `__import__` das zugehörige Modul. Bei der Definition seiner Klasse wird diese dann registriert. Speichere die Änderungen und prüfe die Schlüssel in einem neuen Prozess.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

Erwarte vor dem Aufruf `[]`, dann die Aktienzeile und anschließend `['text']`. Wenn die erste Liste bereits Namen enthält, prüfe, ob noch Importe übrig sind. Führe den Befehl in einem neuen Prozess aus, denn das Leeren des Registers lädt keine Module neu, die bereits in `sys.modules` zwischengespeichert sind.
