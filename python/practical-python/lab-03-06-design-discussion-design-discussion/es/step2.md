# Idea Profunda: "Duck Typing"

[Duck Typing](https://en.wikipedia.org/wiki/Duck_typing) es un concepto de programación informática para determinar si un objeto puede ser utilizado con un propósito particular. Es una aplicación de la [prueba del pato](https://en.wikipedia.org/wiki/Duck_test).

> Si parece un pato, nada como un pato y cuac como un pato, entonces probablemente es un pato.

La segunda versión de `read_data()` acepta cualquier iterable que proporcione líneas CSV como cadenas de texto. Pueden proceder de un archivo o de otra fuente.

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

Prueba los dos archivos de la cartera y una lista de cadenas. Los tres proporcionan líneas de texto CSV. El ejemplo comentado lee la entrada estándar hasta el final del flujo.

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

Hay una gran flexibilidad con este diseño.

_Pregunta: ¿Debemos aceptar o combatir esta flexibilidad?_
