# Flatten a List by One Level

Write `spread(arg)` to return a new list without changing the original. Iterate over `arg`. For a list, use `extend()` to add its elements individually. For any other value, use `append()` to add it as a single item.

```python
def spread(arg):
  ret = []
  for i in arg:
    ret.extend(i) if isinstance(i, list) else ret.append(i)
  return ret
```

```python
spread([1, 2, 3, [4, 5, 6], [7], 8, 9]) # [1, 2, 3, 4, 5, 6, 7, 8, 9]
```
