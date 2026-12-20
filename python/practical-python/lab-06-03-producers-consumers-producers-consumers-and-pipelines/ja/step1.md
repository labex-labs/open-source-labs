# 生産者 - 消費者問題

ジェネレータは、さまざまな形式の「生産者 - 消費者」問題と密接に関連しています。

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` は、`for` が消費する値を生成します。
