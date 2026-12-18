# Exercice 1.19 : Extraction et réaffectation d'éléments de liste

Essayez quelques accès par index :

```python
>>> symlist[0]
'HPQ'
>>> symlist[1]
'AAPL'
>>> symlist[-1]
'GOOG'
>>> symlist[-2]
'DOA'
>>>
```

Essayez de réaffecter une valeur :

```python
>>> symlist[2] = 'AIG'
>>> symlist
['HPQ', 'AAPL', 'AIG', 'MSFT', 'YHOO', 'DOA', 'GOOG']
>>>
```

Effectuez quelques tranches de liste :

```python
>>> symlist[0:3]
['HPQ', 'AAPL', 'AIG']
>>> symlist[-2:]
['DOA', 'GOOG']
>>>
```

Créez une liste vide et ajoutez-y un élément :

```python
>>> mysyms = []
>>> mysyms.append('GOOG')
>>> mysyms
['GOOG']
```

Vous pouvez réaffecter une portion de liste à une autre liste. Par exemple :

```python
>>> symlist[-2:] = mysyms
>>> symlist
['HPQ', 'AAPL', 'AIG', 'MSFT', 'YHOO', 'GOOG']
>>>
```

La liste à gauche de l'affectation (`symlist`) est redimensionnée pour recevoir les éléments de droite (`mysyms`). Dans cet exemple, les deux derniers éléments de `symlist` sont remplacés par l'unique élément de la liste `mysyms`.
