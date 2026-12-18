# Exercice 1.25 : Listes de tout

Une liste peut contenir des objets de n'importe quel type, y compris d'autres listes (listes imbriquées). Essayez :

```python
>>> nums = [101, 102, 103]
>>> items = ['spam', symlist, nums]
>>> items
['spam', ['YHOO', 'RHT', 'HPQ', 'GOOG', 'AIG', 'AAPL', 'AA'], [101, 102, 103]]
```

Observez attentivement la sortie : `items` contient trois éléments. Le premier est une chaîne ; les deux autres sont des listes.

Vous pouvez accéder aux éléments des listes imbriquées en combinant plusieurs opérations d'indexation.

```python
>>> items[0]
'spam'
>>> items[0][0]
's'
>>> items[1]
['YHOO', 'RHT', 'HPQ', 'GOOG', 'AIG', 'AAPL', 'AA']
>>> items[1][1]
'RHT'
>>> items[1][1][2]
'T'
>>> items[2]
[101, 102, 103]
>>> items[2][1]
102
>>>
```

Même si l'on peut construire des structures de listes très complexes, il est généralement préférable de rester simple. En général, une liste contient des valeurs du même type, par exemple uniquement des nombres ou des chaînes. Mélanger différents types de données dans une même liste complique souvent inutilement le code et doit être évité.
