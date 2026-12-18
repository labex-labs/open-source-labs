# Module übersichtlicher organisieren

In diesem Schritt wandelst du das Formatierungsmodul in ein Paket um und behältst dabei den Importpfad für aufrufenden Code bei.

Wenn Python-Projekte wachsen, kann eine einzelne Moduldatei groß werden und mehrere verwandte, aber eigenständige Komponenten enthalten. Dann ist es sinnvoll, das Modul in ein Paket mit Untermodulen aufzuteilen. So wird der Code übersichtlicher, wartbarer und besser erweiterbar.

## Aktuelle Struktur verstehen

Das Modul `tableformat.py` ist ein Beispiel für ein umfangreiches Modul. Es enthält mehrere Formatiererklassen, die Daten jeweils anders formatieren:

- `TableFormatter` (Basisklasse): Sie bildet die Grundlage für alle anderen Formatierer und definiert die grundlegenden Methoden, die diese erben und implementieren.
- `TextTableFormatter`: Formatiert Daten als Klartext.
- `CSVTableFormatter`: Formatiert Daten im CSV-Format (Comma-Separated Values).
- `HTMLTableFormatter`: Formatiert Daten im HTML-Format (Hypertext Markup Language).

Wir ordnen das Modul als Paket mit separaten Dateien für jeden Formatierertyp neu. So wird der Code modularer und leichter zu verwalten.

## Schritt 1: Modul untersuchen

Verwende für jeden Test einen neuen Python-Prozess, damit zuvor importierte Module nicht wiederverwendet werden.

```bash
cd ~/project/structly
ls tableformat.py
```

## Schritt 2: Neue Paketstruktur erstellen

Erstelle nun eine neue Verzeichnisstruktur mit dem Verzeichnis `tableformat` und darin dem Unterverzeichnis `formats`.

```bash
mkdir -p tableformat/formats
```

Der Befehl `mkdir` erstellt Verzeichnisse. Die Option `-p` bedeutet, dass alle erforderlichen übergeordneten Verzeichnisse mit angelegt werden. Gibt es `tableformat` noch nicht, wird es zuerst erstellt und anschließend darin `formats`.

## Schritt 3: Ursprüngliche Datei verschieben und umbenennen

Verschiebe als Nächstes die ursprüngliche Datei `tableformat.py` in die neue Struktur und benenne sie in `formatter.py` um.

```bash
mv tableformat.py tableformat/formatter.py
```

Mit `mv` lassen sich Dateien verschieben oder umbenennen. Hier kommt `tableformat.py` in das Verzeichnis `tableformat` und erhält den Namen `formatter.py`.

## Schritt 4: Code auf separate Dateien aufteilen

Erstelle nun für jeden Formatierer eine Datei und verschiebe den jeweils passenden Code dorthin.

### 1. Datei für den Basisformatierer erstellen

Öffne die verschobene Datei `tableformat/formatter.py`. Ersetze ihren gesamten Inhalt durch die folgende kompakte Implementierung für diese Übung. Sie deckt die drei einfachen Ausgabeformate des Tests ab und lässt die ursprünglichen optionalen Formatierungsargumente weg.

```python
# Base TableFormatter class and utility functions

__all__ = ['TableFormatter', 'print_table', 'create_formatter']

class TableFormatter:
    def headings(self, headers):
        '''
        Emit table headings.
        '''
        raise NotImplementedError()

    def row(self, rowdata):
        '''
        Emit a single row of table data.
        '''
        raise NotImplementedError()

def print_table(objects, columns, formatter):
    '''
    Make a nicely formatted table from a list of objects and attribute names.
    '''
    formatter.headings(columns)
    for obj in objects:
        rowdata = [getattr(obj, name) for name in columns]
        formatter.row(rowdata)

def create_formatter(fmt):
    '''
    Create an appropriate formatter given an output format name.
    '''
    if fmt == 'text':
        from .formats.text import TextTableFormatter
        return TextTableFormatter()
    elif fmt == 'csv':
        from .formats.csv import CSVTableFormatter
        return CSVTableFormatter()
    elif fmt == 'html':
        from .formats.html import HTMLTableFormatter
        return HTMLTableFormatter()
    else:
        raise ValueError(f'Unknown format {fmt}')
```

Die Variable `__all__` legt fest, welche Namen bei `from module import *` importiert werden. Hier sind das nur `TableFormatter`, `print_table` und `create_formatter`.

Die Klasse `TableFormatter` ist die Basisklasse der übrigen Formatierer und definiert die beiden Methoden `headings` und `row`, die Unterklassen implementieren sollen.

Die Funktion `print_table` nimmt eine Objektliste, eine Liste von Spaltennamen und ein Formatiererobjekt entgegen und gibt die Daten formatiert aus.

Die Factory-Funktion `create_formatter` nimmt einen Formatnamen entgegen und gibt das passende Formatiererobjekt zurück. Speichere die Änderungen und schließe den Editor.

### 2. Textformatierer erstellen

```bash
touch tableformat/formats/text.py
```

Füge dieser Datei nur die Klasse `TextTableFormatter` hinzu.

```python
# Text formatter implementation

__all__ = ['TextTableFormatter']

from ..formatter import TableFormatter

class TextTableFormatter(TableFormatter):
    '''
    Emit a table in plain-text format
    '''
    def headings(self, headers):
        print(' '.join('%10s' % h for h in headers))
        print(('-'*10 + ' ')*len(headers))

    def row(self, rowdata):
        print(' '.join('%10s' % d for d in rowdata))
```

`__all__` gibt an, dass bei `from module import *` nur `TextTableFormatter` importiert wird.

Die Anweisung `from ..formatter import TableFormatter` importiert `TableFormatter` aus der Datei `formatter.py` im übergeordneten Verzeichnis.

`TextTableFormatter` erbt von `TableFormatter` und implementiert `headings` und `row`, um Daten als Klartext zu formatieren. Speichere die Datei und schließe den Editor.

### 3. CSV-Formatierer erstellen

```bash
touch tableformat/formats/csv.py
```

Füge dieser Datei nur die Klasse `CSVTableFormatter` hinzu.

```python
# CSV formatter implementation

__all__ = ['CSVTableFormatter']

from ..formatter import TableFormatter

class CSVTableFormatter(TableFormatter):
    '''
    Output data in CSV format.
    '''
    def headings(self, headers):
        print(','.join(headers))

    def row(self, rowdata):
        print(','.join(str(d) for d in rowdata))
```

Wie im vorherigen Schritt gibst du `__all__` an, importierst `TableFormatter` und implementierst `headings` und `row`, um die Daten im CSV-Format auszugeben. Speichere die Datei und schließe den Editor.

### 4. HTML-Formatierer erstellen

```bash
touch tableformat/formats/html.py
```

Füge dieser Datei nur die Klasse `HTMLTableFormatter` hinzu.

```python
# HTML formatter implementation

__all__ = ['HTMLTableFormatter']

from ..formatter import TableFormatter

class HTMLTableFormatter(TableFormatter):
    '''
    Output data in HTML format.
    '''
    def headings(self, headers):
        print('<tr>', end='')
        for h in headers:
            print(f'<th>{h}</th>', end='')
        print('</tr>')

    def row(self, rowdata):
        print('<tr>', end='')
        for d in rowdata:
            print(f'<td>{d}</td>', end='')
        print('</tr>')
```

Auch hier legst du `__all__` fest, importierst `TableFormatter` und implementierst `headings` und `row`, nun für die HTML-Ausgabe. Speichere die Datei und schließe den Editor.

## Schritt 5: Paketinitialisierungsdateien erstellen

`__init__.py` kennzeichnet Verzeichnisse als Python-Pakete. Erstelle solche Dateien sowohl in `tableformat` als auch in `formats`. Die Datei `__init__.py` signalisiert Python, dass das Verzeichnis ein Paket ist.

### 1. Initialisierungsdatei für das Paket `tableformat` erstellen

```bash
touch tableformat/__init__.py
```

Füge der Datei folgenden Inhalt hinzu:

```python
# Re-export the original symbols from tableformat.py
from .formatter import create_formatter, print_table

__all__ = ['create_formatter', 'print_table']
```

Diese Deklarationen stellen `create_formatter` und `print_table` auf Paketebene bereit. Die konkreten Formatiererklassen bleiben in ihren jeweiligen Modulen. Speichere die Änderungen und schließe den Editor.

### 2. Initialisierungsdatei für das Paket `formats` erstellen

```bash
touch tableformat/formats/__init__.py
```

Du kannst die Datei leer lassen oder einen einfachen Docstring hinzufügen:

```python
'''
Format implementations for different output formats.
'''
```

Der Docstring beschreibt kurz den Zweck des Pakets `formats`. Speichere die Datei und schließe den Editor.

## Schritt 6: Neue Struktur testen

Erstelle einen einfachen Test, um zu prüfen, ob die Änderungen funktionieren.

```bash
cd ~/project
touch test_tableformat.py
```

Füge diesen Inhalt in `test_tableformat.py` ein:

```python
# Test the tableformat package restructuring

from structly import *

# Create formatters of each type
text_fmt = create_formatter('text')
csv_fmt = create_formatter('csv')
html_fmt = create_formatter('html')

# Define some test data
class TestData:
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Create a list of test objects
data = [
    TestData('apple', 10),
    TestData('banana', 20),
    TestData('cherry', 30)
]

# Test text formatter
print("\nText Format:")
print_table(data, ['name', 'value'], text_fmt)

# Test CSV formatter
print("\nCSV Format:")
print_table(data, ['name', 'value'], csv_fmt)

# Test HTML formatter
print("\nHTML Format:")
print_table(data, ['name', 'value'], html_fmt)
```

Der Test importiert die erforderlichen Funktionen und Klassen aus `structly`, erstellt Formatierer aller drei Typen, legt Testdaten an und gibt diese mit jedem Formatierer aus. Speichere die Datei und schließe den Editor. Führe den Test aus:

```bash
python3 test_tableformat.py
```

Du solltest dieselben Daten in drei verschiedenen Formaten sehen: Text, CSV und HTML. Wenn die erwartete Ausgabe erscheint, war die Neuorganisation erfolgreich.

Diese einfachen Beispiele verwenden feste Beispielwerte. Für beliebige Texte solltest du einen CSV-Writer zum korrekten Quoting einsetzen und Werte vor der HTML-Ausgabe escapen.
