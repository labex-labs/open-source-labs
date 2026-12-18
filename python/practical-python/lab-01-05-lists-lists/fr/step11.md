# Exercice 1.23 : Tri

Pour trier une liste, utilisez la méthode `sort()` :

```python
>>> symlist.sort()
>>> symlist
['AA', 'AAPL', 'AIG', 'GOOG', 'HPQ', 'RHT', 'YHOO']
>>>
```

Pour la trier dans l'ordre inverse, essayez ceci :

```python
>>> symlist.sort(reverse=True)
>>> symlist
['YHOO', 'RHT', 'HPQ', 'GOOG', 'AIG', 'AAPL', 'AA']
>>>
```

Note : le tri modifie le contenu de la liste « sur place ». Les éléments sont réordonnés dans la liste existante ; aucune nouvelle liste n'est créée.
