# Control de símbolos exportados con __all__

En este paso definirás los nombres públicos de tres módulos y los volverás a exportar desde el paquete.

## ¿Qué es `__all__`?

Cuando un módulo define `__all__`, una importación con comodín utiliza los nombres incluidos en esa lista. Esta lista `__all__` no impide importar explícitamente otros nombres.

## Modificar cada submódulo

En WebIDE, agrega una declaración cerca del principio de cada archivo existente. Conserva sus importaciones y definiciones. En `structly/structure.py`, exporta la clase base.

```python
__all__ = ['Structure']
```

En `structly/reader.py`, exporta las dos funciones de lectura definidas en ese archivo. Incluir un nombre inexistente haría fallar una importación con comodín.

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

En `structly/tableformat.py`, exporta la fábrica y la función de impresión.

```python
__all__ = ['create_formatter', 'print_table']
```

## Unificar las importaciones en `__init__.py`

Guarda lo siguiente en `structly/__init__.py`. El punto inicial hace referencia a un módulo dentro de este paquete.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## Probar los cambios

Crea `~/project/test_structly.py` con este código.

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

Ejecuta la prueba en la terminal.

```bash
cd ~/project
python3 test_structly.py
```

Deberías ver `Successfully imported all required symbols!`. Si falta algún nombre, compara las declaraciones con los nombres de las funciones presentes en los archivos proporcionados.
