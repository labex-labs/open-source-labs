# Utilizando importaciones dinámicas

En este paso cargarás un módulo de formateador solo cuando se solicite. Elimina las tres importaciones que están debajo de `TableFormatter` en `structly/tableformat/formatter.py`. Deja intactos el registro y los mixins. Guarda el archivo y prueba antes de cambiar la fábrica.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

Espera `RuntimeError: Unknown format text`. El registro está vacío porque todavía no se ha creado ninguna subclase de formateador. Sustituye `create_formatter` por esta función.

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

La primera comprobación limita los nombres de módulo permitidos. Si falta en el registro un nombre admitido, `__import__` carga el módulo correspondiente y la definición de su clase activa el registro. Guarda el archivo y comprueba las claves en un proceso nuevo.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

Espera `[]` antes de la llamada, la fila de acciones y luego `['text']`. Si la primera lista ya contiene nombres, comprueba si quedan importaciones. Ejecuta el comando en un proceso nuevo porque vaciar el registro no vuelve a cargar los módulos que están en caché en `sys.modules`.
