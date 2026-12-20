# Nombres de archivos versus Iterables

Compara estos dos programas que devuelven la misma salida.

```python
import csv

# Provide a filename
def read_data(filename):
    records = []
    with open(filename, newline='') as f:
        for row in csv.reader(f):
            records.append(row)
    return records

d = read_data('portfolio.csv')
```

```python
import csv

# Provide lines
def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records

with open('portfolio.csv', newline='') as f:
    d = read_data(f)
```

- ¿Cuál de estas funciones prefieres? ¿Por qué?
- ¿Cuál de estas funciones es más flexible?
