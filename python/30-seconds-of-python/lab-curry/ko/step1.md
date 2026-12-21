# functools.partial을 사용한 부분 적용

`functools.partial()`을 사용하여 `curry(fn, *args)`를 구현하세요. 저장한 위치 인수를 먼저 전달하고 호출 시 받은 인수를 그 뒤에 붙여 `fn`에 전달하는 호출 가능 객체를 반환하세요.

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
