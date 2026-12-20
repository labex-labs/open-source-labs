# Tiefes Konzept: "Duck Typing"

[Duck Typing](https://en.wikipedia.org/wiki/Duck_typing) ist ein Begriff der Computerprogrammierung, um zu bestimmen, ob ein Objekt für einen bestimmten Zweck verwendet werden kann. Es ist eine Anwendung des [Entenprüfungsverfahrens](https://en.wikipedia.org/wiki/Duck_test).

> Wenn es wie eine Ente aussieht, schwimmt wie eine Ente und quakt wie eine Ente, dann ist es wahrscheinlich eine Ente.

Die zweite Version von `read_data()` akzeptiert jedes iterierbare Objekt, das CSV-Zeilen als Zeichenketten liefert. Diese können aus einer Datei oder einer anderen Quelle stammen.

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

Probiere die beiden Portfoliodateien und eine Liste von Zeichenketten aus. Alle drei liefern CSV-Zeilen. Das auskommentierte Beispiel liest die Standardeingabe bis zum Ende des Datenstroms.

```python
import gzip
import sys

# Try each input separately with a matching data source.
with open('portfolio.csv', newline='') as lines:
    data = read_data(lines)

with gzip.open('portfolio.csv.gz', 'rt', newline='') as lines:
    data = read_data(lines)

# Read standard input until end-of-file.
# data = read_data(sys.stdin)

# A list of strings works too.
lines = ['ACME,50,91.1', 'IBM,75,123.45']
data = read_data(lines)
```

Diese Designentscheidung bietet beträchtliche Flexibilität.

_Frage: Sollten wir uns dieser Flexibilität annähern oder dagegen kämpfen?_
