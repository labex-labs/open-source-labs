# Opérations sur les listes

Une liste peut contenir des éléments de n'importe quel type. Ajoutez un élément avec `append()` :

```python
names.append('Murphy')    # Adds at end
names.insert(2, 'Aretha') # Inserts in middle
```

Utilisez `+` pour concaténer des listes :

```python
s = [1, 2, 3]
t = ['a', 'b']
s + t           # [1, 2, 3, 'a', 'b']
```

Les listes sont indexées par des entiers. L'indexation commence à `0`.

```python
names = [ 'Elwood', 'Jake', 'Curtis' ]

names[0]  # 'Elwood'
names[1]  # 'Jake'
names[2]  # 'Curtis'
```

Les indices négatifs comptent à partir de la fin.

```python
names[-1] # 'Curtis'
```

Vous pouvez remplacer n'importe quel élément d'une liste.

```python
names[1] = 'Joliet Jake'
names                     # [ 'Elwood', 'Joliet Jake', 'Curtis' ]
```

La fonction `len()` donne la longueur d'une liste.

```python
names = ['Elwood','Jake','Curtis']
len(names)  # 3
```

Test d'appartenance avec `in` et `not in` :

```python
'Elwood' in names       # True
'Britney' not in names  # True
```

Répéter une liste avec `s * n` :

```python
s = [1, 2, 3]
s * 3   # [1, 2, 3, 1, 2, 3, 1, 2, 3]
```
