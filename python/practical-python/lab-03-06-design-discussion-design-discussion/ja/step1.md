# ファイル名と反復可能オブジェクト

同じ出力を返すこの 2 つのプログラムを比較しましょう。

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

- これらの関数のどちらが好きですか？なぜですか？
- これらの関数のどちらがより柔軟ですか？
