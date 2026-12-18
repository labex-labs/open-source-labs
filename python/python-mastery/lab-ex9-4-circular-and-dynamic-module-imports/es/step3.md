# Implementando el registro de subclases

En este paso sustituirás la lógica de selección por un diccionario de clases de formateador. Inspecciona el nombre del módulo desde un proceso nuevo.

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

Deberías ver primero `tableformat.formats.text` y después `text`. En `structly/tableformat/formatter.py`, reemplaza únicamente la clase `TableFormatter`. Por ahora, conserva debajo de ella las tres importaciones.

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

Python llama a `__init_subclass__` cuando se define una subclase. Usa el último componente del nombre de su módulo como clave. La comprobación del módulo excluye las subclases temporales creadas por los mixins definidos en este archivo.

Sustituye la función `create_formatter` existente por esta versión y guarda el archivo.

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

Inspecciona los nombres registrados y prueba una fila.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

Busca `['csv', 'html', 'text']` seguido de la fila de acciones. Los tres módulos todavía se cargan al inicio porque las importaciones siguen debajo de la clase base.
