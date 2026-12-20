# Idée profonde : "Duck Typing"

[Duck Typing](https://en.wikipedia.org/wiki/Duck_typing) est un concept de programmation informatique pour déterminer si un objet peut être utilisé à une fin particulière. C'est une application du [test canard](https://en.wikipedia.org/wiki/Duck_test).

> Si ça ressemble à un canard, nage comme un canard et canarde comme un canard, alors c'est probablement un canard.

La deuxième version de `read_data()` accepte tout itérable qui fournit des lignes CSV sous forme de chaînes de caractères. Elles peuvent provenir d’un fichier ou d’une autre source.

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

Essayez les deux fichiers du portefeuille et une liste de chaînes. Chacun fournit des lignes de texte CSV. L’exemple en commentaire lit l’entrée standard jusqu’à la fin du flux.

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

Il y a une flexibilité considérable avec cette conception.

_Question : Devrions-nous accepter ou combattre cette flexibilité?_
