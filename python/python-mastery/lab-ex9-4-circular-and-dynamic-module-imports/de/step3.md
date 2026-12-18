# Unterklassen registrieren

In diesem Schritt ersetzt du die Auswahl-Logik durch ein Wörterbuch mit Formatiererklassen. Untersuche den Modulnamen in einem neuen Prozess.

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

Erwarte zuerst `tableformat.formats.text` und danach `text`. Ersetze in `structly/tableformat/formatter.py` nur die Klasse `TableFormatter`. Lass die drei darunterstehenden Importe vorerst stehen.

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

Python ruft `__init_subclass__` auf, wenn eine Unterklasse definiert wird. Verwende den letzten Bestandteil ihres Modulnamens als Schlüssel. Die Modulprüfung schließt temporäre Unterklassen aus, die von den Mixins in dieser Datei erzeugt werden.

Ersetze die vorhandene Funktion `create_formatter` durch diese Version und speichere die Datei.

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

Untersuche die registrierten Namen und teste eine Zeile.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

Achte auf `['csv', 'html', 'text']`, gefolgt von der Aktienzeile. Alle drei Module werden weiterhin beim Start geladen, weil die Importe unterhalb der Basisklasse noch vorhanden sind.
