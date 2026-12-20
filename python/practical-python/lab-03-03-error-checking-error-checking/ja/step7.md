# すべてのエラーをキャッチする

`except Exception` は `ValueError` など、アプリケーションで起きる例外の多くを捕捉します。`KeyboardInterrupt` や `SystemExit` は対象外です。

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

一般的に、そのようなコードを書くのは良い考えではありません。なぜなら、エラーが発生した理由が分からなくなってしまうからです。
