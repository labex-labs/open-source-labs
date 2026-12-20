# 下から上のスタイル

関数は構築ブロックとして扱われます。小さくて単純なブロックが先に来ます。

```python
# myprogram.py
def foo(x):
    ...

def bar(x):
    ...
    foo(x)          # Defined above
    ...

def spam(x):
    ...
    bar(x)          # Defined above
    ...

spam(42)            # Code that uses the functions appears at the end
```

後の関数は前の関数をベースに構築されます。再び、これはただのスタイルの問題です。上記のプログラムで重要なのは、`spam(42)` の呼び出しが最後に来ることだけです。
