# Частичное применение с помощью functools.partial

Реализуйте `curry(fn, *args)` с помощью `functools.partial()`. Верните вызываемый объект, который передаёт в `fn` сначала сохранённые позиционные аргументы, а затем аргументы, полученные при вызове.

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
