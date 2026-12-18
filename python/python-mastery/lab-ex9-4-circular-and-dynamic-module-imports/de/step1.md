# Das Importproblem verstehen

In diesem Schritt verfolgst du die Abhängigkeiten eines Python-Pakets. Öffne in der WebIDE das Terminal und verwende das Projektstammverzeichnis, um die Dateien zu untersuchen. Der Ordner `structly` enthält das Paket `tableformat`.

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

Suche in `formatter.py` die Klasse `class TableFormatter(ABC)` und die drei Importanweisungen unterhalb dieser Klasse. Die Mixins sind in derselben Datei definiert. Suche in `formats/text.py` nach dem Import von `TableFormatter` aus dem übergeordneten Modul.

```python
from ..formatter import TableFormatter
```

Der Textformatierer benötigt die Basisklasse, wenn Python die Unterklasse definiert. Was passiert, wenn das übergeordnete Modul versucht, den Textformatierer zu laden, bevor es diese Klasse definiert hat?
