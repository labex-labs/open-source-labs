# Exercice 1.22 : Ajout, insertion et suppression d'éléments

Utilisez `append()` pour ajouter le symbole `'RHT'` à la fin de `symlist`.

```python
>>> symlist.append('RHT') # append 'RHT'
>>> symlist
['HPQ', 'AAPL', 'AIG', 'MSFT', 'YHOO', 'GOOG', 'RHT']
>>>
```

Utilisez `insert()` pour insérer le symbole `'AA'` en deuxième position dans la liste.

```python
>>> symlist.insert(1, 'AA') # Insert 'AA' as the second item in the list
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'MSFT', 'YHOO', 'GOOG', 'RHT']
>>>
```

Utilisez `remove()` pour supprimer `'MSFT'` de la liste.

```python
>>> symlist.remove('MSFT') # Remove 'MSFT'
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'YHOO', 'GOOG', 'RHT']
>>>
```

Ajoutez une occurrence supplémentaire de `'YHOO'` à la fin de la liste.

_Note : une liste peut parfaitement contenir plusieurs fois la même valeur._

```python
>>> symlist.append('YHOO') # Append 'YHOO'
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'YHOO', 'GOOG', 'RHT', 'YHOO']
>>>
```

Utilisez `index()` pour trouver la première position de `'YHOO'` dans la liste.

```python
>>> symlist.index('YHOO') # Find the first index of 'YHOO'
4
>>> symlist[4]
'YHOO'
>>>
```

Comptez le nombre d'occurrences de `'YHOO'` :

```python
>>> symlist.count('YHOO')
2
>>>
```

Supprimez la première occurrence de `'YHOO'`.

```python
>>> symlist.remove('YHOO') # Remove first occurrence 'YHOO'
>>> symlist
['HPQ', 'AA', 'AAPL', 'AIG', 'GOOG', 'RHT', 'YHOO']
>>>
```

Il n'existe pas de méthode pour trouver ou supprimer toutes les occurrences d'un élément. Vous verrez à la section 2 une façon élégante de le faire.
