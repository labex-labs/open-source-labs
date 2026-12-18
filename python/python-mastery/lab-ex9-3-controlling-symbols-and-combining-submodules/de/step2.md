# Exportierte Namen mit `__all__` steuern

In diesem Schritt legst du die öffentlichen Namen von drei Modulen fest und exportierst sie erneut aus dem Paket.

## Was ist `__all__`?

Wenn ein Modul `__all__` definiert, verwendet ein Wildcard-Import die dort aufgeführten Namen. Andere Namen können weiterhin ausdrücklich importiert werden.

## Jedes Untermodul ändern

Füge in der WebIDE nahe dem Anfang jeder vorhandenen Datei eine Deklaration ein. Lass die vorhandenen Importe und Definitionen bestehen. Gib in `structly/structure.py` die Basisklasse zum Export frei.

```python
__all__ = ['Structure']
```

Gib in `structly/reader.py` die beiden in dieser Datei definierten Lesefunktionen frei. Ein nicht vorhandener Name würde einen Wildcard-Import fehlschlagen lassen.

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

Gib in `structly/tableformat.py` die Factory und die Ausgabefunktion frei.

```python
__all__ = ['create_formatter', 'print_table']
```

## Einheitliche Importe in `__init__.py`

Speichere Folgendes in `structly/__init__.py`. Der führende Punkt verweist auf ein Modul innerhalb dieses Pakets.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## Änderungen testen

Erstelle `~/project/test_structly.py` mit folgendem Code.

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

Führe den Test im Terminal aus.

```bash
cd ~/project
python3 test_structly.py
```

Erwarte `Successfully imported all required symbols!`. Fehlt ein Name, vergleiche die Deklarationen mit den Funktionsnamen in den bereitgestellten Dateien.
