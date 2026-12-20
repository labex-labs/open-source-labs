# 深い考え方：「ダックタイピング」

[ダックタイピング](https://en.wikipedia.org/wiki/Duck_typing) は、オブジェクトが特定の目的に使用できるかどうかを判断するコンピュータプログラミングの概念です。これは、[ダックテスト](https://en.wikipedia.org/wiki/Duck_test) の応用です。

> 見た目がアヒルで、泳ぎ方がアヒルで、鳴き声がアヒルなら、おそらくそれはアヒルです。

2 番目の `read_data()` は、CSV の各行を文字列として返すイテラブルを受け取ります。行はファイルからでも、ほかのデータソースからでも取得できます。

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

ポートフォリオの 2 つのファイルと文字列のリストを試してください。いずれも CSV のテキストを 1 行ずつ渡せます。コメントにした例は、標準入力をストリームの末尾まで読み取ります。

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

この設計にはかなりの柔軟性があります。

_質問：この柔軟性を受け入れるべきか、抵抗するべきか？_
