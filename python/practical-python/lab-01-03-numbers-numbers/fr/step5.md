# Comparaisons

Les opérateurs de comparaison / relationnels suivants fonctionnent avec les nombres :

    x < y      Moins que
    x <= y     Moins ou égal à
    x > y      Plus que
    x >= y     Plus ou égal à
    x == y     Égal à
    x!= y     Différent de

Vous pouvez former des expressions booléennes plus complexes en utilisant

`and` (et), `or` (ou), `not` (non)

Voici quelques exemples :

```python
if b >= a and b <= c:
    print('b is between a and c')

if not (b < a or b > c):
    print('b is still between a and c')
```
