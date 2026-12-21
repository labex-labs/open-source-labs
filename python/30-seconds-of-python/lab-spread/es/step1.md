# Aplanar una lista un solo nivel

Escribe `spread(arg)` para devolver una lista nueva sin modificar la original. Recorre `arg`. Si el elemento es una lista, usa `extend()` para añadir sus elementos por separado. Para cualquier otro valor, usa `append()` para añadirlo como un solo elemento.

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
