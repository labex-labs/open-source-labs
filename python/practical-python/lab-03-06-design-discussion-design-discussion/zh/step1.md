# 文件名与可迭代对象

比较这两个返回相同输出的程序。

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

- 你更喜欢这两个函数中的哪一个？为什么？
- 这两个函数中哪一个更灵活？
