# Itération et recherche dans les listes

Utilisez `for` pour parcourir les éléments d'une liste.

```python
for name in names:
    # use name
    # e.g. print(name)
    ...
```

Cela ressemble à une boucle `foreach` dans d'autres langages de programmation.

Pour trouver rapidement la position d'un élément, utilisez `index()`.

```python
names = ['Elwood','Jake','Curtis']
names.index('Curtis')   # 2
```

Si l'élément apparaît plusieurs fois, `index()` renvoie l'index de sa première occurrence.

Si l'élément est absent, la méthode déclenche une exception `ValueError`.
