# Alle Namen aus dem Paket exportieren

In diesem Schritt legst du fest, welche Namen ein Wildcard-Import aus `structly` bereitstellt.

Eine gute Paketorganisation ist entscheidend, um Code effektiv zu verwalten. Mit `__all__` steuerst du, welche Namen ein Modul exportiert. Nun machen wir die Paketorganisation einen Schritt umfassender und legen fest, welche Namen auf Paketebene exportiert werden sollen. Namen zu exportieren bedeutet, bestimmte Funktionen, Klassen oder Variablen anderen Teilen des Codes und den Nutzern des Pakets verfügbar zu machen.

## `__all__` zum Paket hinzufügen

Mit Python-Paketen möchtest du möglicherweise steuern, welche Namen durch `from structly import *` zugänglich sind. Dafür dient die Liste `__all__` in der `__init__.py`-Datei des Pakets. Sie legt mit `__all__` genau fest, welche Namen ein solcher Import bereitstellt. Der Ausdruck `from structly import *` greift auf die so festgelegten Namen zu.

Erstelle zunächst die Datei `__init__.py` oder aktualisiere sie. Mit `touch` erstellst du sie, falls sie noch nicht vorhanden ist.

```bash
touch ~/project/structly/__init__.py
```

Öffne nun `__init__.py` und füge eine Liste `__all__` mit allen Namen hinzu, die exportiert werden sollen. Die Namen stammen aus den Modulen `structure`, `reader` und `tableformat`.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *

# Define what symbols are exported when using "from structly import *"
__all__ = ['Structure',  # from structure
           'read_csv_as_instances', 'read_csv_as_dicts',  # from reader
           'create_formatter', 'print_table']  # from tableformat
```

Speichere die Datei und schließe den Editor.

## `import *` verstehen

Das Muster `from module import *` wird in den meisten Python-Programmen nicht empfohlen. Dafür gibt es mehrere Gründe:

- Es kann den Namensraum mit unerwarteten Namen füllen. So können unerwartete Variablen oder Funktionen zu Namenskonflikten führen.
- Die Herkunft einzelner Namen ist nicht klar. Bei `import *` ist schwer zu erkennen, aus welchem Modul ein Name stammt, was Verständnis und Wartung erschwert.
- Es kann zu Überschattungen kommen. Eine Überschattung liegt vor, wenn eine lokale Variable oder Funktion denselben Namen wie eine Variable oder Funktion aus einem anderen Modul hat, was unerwartetes Verhalten verursachen kann.

In bestimmten Fällen ist `import *` dennoch passend:

- Bei Paketen, die als zusammenhängende Einheit gedacht sind. Dann kann `import *` den Zugriff auf alle benötigten Namen erleichtern.
- Wenn das Paket mit `__all__` eine eindeutige Schnittstelle festlegt. So lässt sich kontrollieren, welche Namen exportiert werden, und der Wildcard-Import wird sicherer.
- Bei interaktiver Verwendung, etwa in einer Python-REPL (Read-Eval-Print Loop). Dort kann es praktisch sein, alle Namen auf einmal zu importieren.

## Mit `import *` testen

Erstelle eine weitere Testdatei, um zu prüfen, ob alle Namen auf einmal importiert werden können. Verwende dazu `touch`.

```bash
touch ~/project/test_import_all.py
```

Öffne `test_import_all.py` und füge den folgenden Inhalt ein. Der Code importiert alle Namen aus dem Paket `structly` und prüft anschließend, ob einige wichtige Namen verfügbar sind.

```python
# Test importing everything at once

from structly import *

# Try using the imported symbols
print(f"Structure symbol is available: {Structure is not None}")
print(f"read_csv_as_instances symbol is available: {read_csv_as_instances is not None}")
print(f"create_formatter symbol is available: {create_formatter is not None}")
print(f"print_table symbol is available: {print_table is not None}")

print("All symbols successfully imported!")
```

Speichere die Datei und schließe den Editor. Führe dann den Test aus: Wechsle mit `cd` in das Projektverzeichnis und starte das Python-Skript.

```bash
cd ~/project
python3 test_import_all.py
```

Wenn alles korrekt eingerichtet ist, sollte eine Bestätigung erscheinen, dass alle Namen erfolgreich importiert wurden.
