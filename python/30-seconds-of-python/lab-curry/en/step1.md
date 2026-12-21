# Partial Application with functools.partial

Write `curry(fn, *args)` using `functools.partial()`. Return a callable that passes the saved positional arguments to `fn` before any arguments supplied later.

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
