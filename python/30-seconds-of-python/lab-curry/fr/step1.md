# Application partielle avec functools.partial

Écrivez `curry(fn, *args)` à l’aide de `functools.partial()`. Renvoyez un objet appelable qui transmet à `fn` les arguments positionnels mémorisés avant ceux fournis à chaque appel.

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
