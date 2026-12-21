# 使用 functools.partial 实现偏应用

请用 `functools.partial()` 实现 `curry(fn, *args)`，返回一个可调用对象。调用它时，先把预先保存的位置参数传给 `fn`，再传入本次调用提供的参数。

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
