# 捕获所有错误

`except Exception` 能捕获包括 `ValueError` 在内的大多数应用程序异常，但不会捕获 `KeyboardInterrupt` 和 `SystemExit`。

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

一般来说，编写这样的代码不是个好主意，因为你根本不知道它为什么会失败。
