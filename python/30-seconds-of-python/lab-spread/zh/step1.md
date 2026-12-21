# 将嵌套列表展平一层

编写 `spread(arg)`，返回一个新列表，保持原列表不变。遍历 `arg`，遇到列表时用 `extend()` 逐个加入其中的元素。遇到其他值时用 `append()` 把它作为单个元素加入。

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
