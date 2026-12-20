# 深度理解：“鸭子类型”

[鸭子类型](https://en.wikipedia.org/wiki/Duck_typing) 是一种计算机编程概念，用于确定一个对象是否可用于特定目的。它是 [鸭子测试](https://en.wikipedia.org/wiki/Duck_test) 的一种应用。

> 如果它看起来像鸭子，游泳方式像鸭子，叫声也像鸭子，那么它很可能就是一只鸭子。

第二版 `read_data()` 接受任何能逐行提供 CSV 字符串的可迭代对象。这些行可以来自文件，也可以来自其他数据源。

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

试着读取两个投资组合文件和一个字符串列表。它们都能逐行提供 CSV 文本。注释中的示例会从标准输入读取，直到输入流结束。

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

这种设计具有相当大的灵活性。

_问题：我们应该接受还是抵制这种灵活性？_
