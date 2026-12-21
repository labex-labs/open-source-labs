# functools.partial による部分適用

`functools.partial()` を使って `curry(fn, *args)` を実装してください。呼び出すと、保存した位置引数に続けて呼び出し時の引数を `fn` に渡す、呼び出し可能なオブジェクトを返します。

```python
from functools import partial

def curry(fn, *args):
  return partial(fn, *args)
```

```python
add = lambda x, y: x + y
add10 = curry(add, 10)
add10(20) # 30
```
