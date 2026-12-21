# 리스트를 한 단계만 평탄화하기

원본을 변경하지 않고 새 리스트를 반환하는 `spread(arg)`를 작성하세요. `arg`를 순회하면서 리스트를 만나면 `extend()`로 그 안의 요소를 개별적으로 추가하세요. 그 외의 값은 `append()`로 하나의 요소로 추가하세요.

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
