# Aplatir une liste sur un seul niveau

Écrivez `spread(arg)` pour renvoyer une nouvelle liste sans modifier la liste initiale. Parcourez `arg`. Pour une liste, utilisez `extend()` afin d’ajouter ses éléments séparément. Pour toute autre valeur, utilisez `append()` pour l’ajouter comme un seul élément.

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
