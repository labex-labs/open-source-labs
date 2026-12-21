# リストを 1 階層だけ平坦化する

元のリストを変更せず、新しいリストを返す `spread(arg)` を実装してください。`arg` を順に調べ、リストの場合は `extend()` で中の要素を個別に追加します。それ以外の値は `append()` で 1 つの要素として追加します。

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
