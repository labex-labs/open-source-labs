# Listes et mathématiques

_Avertissement : les listes ne sont pas conçues pour effectuer des opérations mathématiques._

```python
>>> nums = [1, 2, 3, 4, 5]
>>> nums * 2
[1, 2, 3, 4, 5, 1, 2, 3, 4, 5]
>>> nums + [10, 11, 12, 13, 14]
[1, 2, 3, 4, 5, 10, 11, 12, 13, 14]
```

En particulier, les listes ne représentent pas des vecteurs ou des matrices comme dans MATLAB, Octave ou R. Des bibliothèques, comme [numpy](https://numpy.org), peuvent fournir ces fonctionnalités.

Dans cet exercice, nous allons examiner le type liste de Python. Dans la dernière section, vous avez manipulé une chaîne contenant des symboles boursiers.

```python
>>> symbols = 'HPQ,AAPL,IBM,MSFT,YHOO,DOA,GOOG'
```

Découpez-la en une liste de noms avec la méthode de chaîne `split()` :

```python
>>> symlist = symbols.split(',')
```
