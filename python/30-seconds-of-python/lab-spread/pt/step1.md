# Achatar uma lista em apenas um nível

Escreva `spread(arg)` para retornar uma nova lista sem alterar a original. Percorra `arg`. Para cada lista, use `extend()` para adicionar seus elementos individualmente. Para os demais valores, use `append()` para adicionar cada valor como um único elemento.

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
