# Глубокая идея: "Duck Typing"

[Duck Typing](https://en.wikipedia.org/wiki/Duck_typing) - это концепция компьютерного программирования для определения, может ли объект быть использован для определенной цели. Это приложение [теста утки](https://en.wikipedia.org/wiki/Duck_test).

> Если оно выглядит как утка, плавает как утка и крякает как утка, то, вероятно, это утка.

Вторая версия `read_data()` принимает любой итерируемый объект, который выдаёт строки CSV в виде текста. Их источником может быть файл или другой объект.

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

Попробуйте прочитать оба файла портфеля и список строк. Каждый источник выдаёт строки в формате CSV. Закомментированный пример читает стандартный ввод до конца потока.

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

В этом дизайне есть значительная гибкость.

_Вопрос: Следует ли мы принимать или бороться с этой гибкостью?_
