# Eine setup.py-Datei erstellen

In diesem Schritt erstellst du aus den bereitgestellten Dateien ein kleines Paket. Die Übung verwendet den vorhandenen `setup.py`-Workflow des Projekts. Verwende einen frischen Lab-Arbeitsbereich. Prüfe vor dem Kopieren der Dateien, ob das Verzeichnis `porty-app` bereits vorhanden ist.

```bash
cd ~/project
ls
```

Falls du bereits ein Projekt mit diesem Namen hast, sichere es, bevor du fortfährst. Gruppiere in einem frischen Arbeitsbereich die Python-Module im Ordner `porty` und lass die Datendateien im übergeordneten Verzeichnis.

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

Speichere diese Datei unter `~/project/porty-app/setup.py`. Der Paketfinder sucht im aktuellen Projekt nach Paketen wie `porty`.

```python
# setup.py
import setuptools

setuptools.setup(
    name="porty",
    version="0.0.1",
    author="Your Name",
    author_email="you@example.com",
    description="Practical Python Code",
    packages=setuptools.find_packages(),
)
```
