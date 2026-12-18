# Komplexität von Paketimporten verstehen

In diesem Schritt untersuchst du das bereitgestellte Paket `structly` in der WebIDE. Sobald du mit Python-Paketen arbeitest, merkst du schnell, dass Modulimporte recht komplex und ausführlich werden können. Das erschwert das Lesen und Schreiben des Codes. In diesem Lab siehst du dir das genauer an und lernst, wie du den Importprozess vereinfachen kannst.

## Aktuelle Importstruktur

Öffne zuerst das Terminal. Damit kannst du mit dem Betriebssystem deines Computers interagieren. Wechsle anschließend in das Projektverzeichnis, in dem die Dateien des Python-Projekts liegen. Verwende dafür den Befehl `cd`, kurz für „change directory“ (Verzeichnis wechseln).

```bash
cd ~/project
```

Nun kannst du die aktuelle Struktur des Pakets `structly` untersuchen. Das `structly`-Paket organisiert zusammengehörige Python-Module. Mit `ls -la` listest du alle Dateien und Verzeichnisse im Paket auf, auch versteckte.

```bash
ls -la structly
```

Im Paket `structly` findest du mehrere Python-Module mit Funktionen und Klassen. Um ihre Funktionalität zu nutzen, sind derzeit jedoch lange Importanweisungen nötig. Zum Beispiel:

```python
from structly.structure import Structure
from structly.reader import read_csv_as_instances
from structly.tableformat import create_formatter, print_table
```

Solche langen Importpfade sind umständlich, vor allem wenn du sie mehrfach im Code brauchst. Außerdem machen sie den Code schwerer lesbar und damit schwieriger zu verstehen oder zu debuggen. In diesem Lab lernst du, das Paket so zu organisieren, dass die Importe einfacher werden.

Sehen wir uns zuerst die Datei `__init__.py` des Pakets an. Diese besondere Datei wird beim Import des Pakets ausgeführt und kann es initialisieren sowie erforderliche Importe einrichten.

```bash
cat structly/__init__.py
```

Die Datei `__init__.py` ist wahrscheinlich leer oder enthält nur wenig Code. In den nächsten Schritten ändern wir die Datei `__init__.py`, um die Importanweisungen zu vereinfachen.

## Ziel

Am Ende dieses Labs sollen deutlich einfachere Importanweisungen möglich sein. Statt der langen Importpfade von oben kannst du beispielsweise Folgendes verwenden:

```python
from structly import Structure, read_csv_as_instances, create_formatter, print_table
```

Oder sogar:

```python
from structly import *
```

Mit diesen einfacheren Importen wird der Code übersichtlicher und leichter zu bearbeiten. Außerdem sparst du beim Schreiben und Warten Zeit und Aufwand.
