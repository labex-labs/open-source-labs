# Zirkuläre Importe untersuchen

In diesem Schritt löst du einen zirkulären Import aus und stellst anschließend den funktionsfähigen Zustand wieder her. Führe die folgenden Befehle in `~/project/structly` aus. Importiere das Paket `tableformat` direkt, damit du es unabhängig vom übergeordneten Paket und der Portfoliodatei testen kannst.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Erwarte eine Zeile mit `IBM`, `50` und `91.1`. Öffne in der WebIDE `structly/tableformat/formatter.py`. Verschiebe diese drei Zeilen direkt unter den Import aus `abc`. Entferne sie an ihrer bisherigen Stelle und speichere die Datei.

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

Starte einen neuen Interpreter, indem du den Test wiederholst.

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

Erwarte einen `ImportError`, der `TableFormatter` und ein teilweise initialisiertes Modul erwähnt. Python hat bereits ein Modulobjekt für `formatter.py` angelegt, aber die Ausführung hat die Klassendefinition noch nicht erreicht, als `text.py` versucht, sie zu importieren.

Verschiebe alle drei Zeilen zurück unter die vollständige Definition der Klasse `TableFormatter` und oberhalb von `class ColumnFormatMixin`. Speichere die Datei und führe denselben Befehl erneut aus. Fahre fort, sobald die unveränderte Aktienzeile wieder erscheint.
