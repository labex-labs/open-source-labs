# Имена файлов versus Итерируемые объекты

Сравните эти два программы, которые возвращают один и тот же вывод.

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

- Какую из этих функций вы предпочитаете? Почему?
- Какая из этих функций более гибкая?
