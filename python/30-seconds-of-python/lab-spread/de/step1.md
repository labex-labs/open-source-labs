# Eine Liste um eine Ebene abflachen

Schreiben Sie `spread(arg)` so, dass die Funktion eine neue Liste zurückgibt und das Original unverändert lässt. Durchlaufen Sie `arg`. Bei einer Liste fügen Sie deren Elemente mit `extend()` einzeln hinzu. Jeden anderen Wert fügen Sie mit `append()` als einzelnes Element hinzu.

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
