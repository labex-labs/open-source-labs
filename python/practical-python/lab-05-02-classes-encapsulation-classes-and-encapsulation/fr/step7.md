# Propriétés

Il existe une approche alternative au modèle précédent.

```python
class Stock:
    def __init__(self, name, shares, price):
        self.name = name
        self.shares = shares
        self.price = price

    @property
    def shares(self):
        return self._shares

    @shares.setter
    def shares(self, value):
        if not isinstance(value, int):
            raise TypeError('Expected int')
        self._shares = value
```

L'accès aux attributs normaux déclenche désormais les méthodes getter et setter situées sous `@property` et `@shares.setter`.

```python
>>> s = Stock('IBM', 50, 91.1)
>>> s.shares         # Triggers @property
50
>>> s.shares = 75    # Triggers @shares.setter
>>>
```

Le code qui utilise `s.shares` peut rester tel quel. Toute affectation à `self.shares` appelle le setter, y compris celle effectuée dans `__init__()`.

```python
class Stock:
    def __init__(self, name, shares, price):
        self.name = name
        # This assignment calls the setter below.
        self.shares = shares
        self.price = price

    @property
    def shares(self):
        return self._shares

    @shares.setter
    def shares(self, value):
        if not isinstance(value, int):
            raise TypeError('Expected int')
        self._shares = value
```

Il existe souvent une confusion entre une propriété et l'utilisation de noms privés. Bien qu'une propriété utilise internement un nom privé comme `_shares`, le reste de la classe (et non la propriété) peut continuer à utiliser un nom comme `shares`.

Les propriétés sont également utiles pour les attributs de données calculés.

```python
class Stock:
    def __init__(self, name, shares, price):
        self.name = name
        self.shares = shares
        self.price = price

    @property
    def cost(self):
        return self.shares * self.price
    ...
```

Cela vous permet d'omettre les parenthèses supplémentaires, cachant le fait qu'il s'agit en réalité d'une méthode :

```python
>>> s = Stock('GOOG', 100, 490.1)
>>> s.shares # Instance variable
100
>>> s.cost   # Computed Value
49010.0
>>>
```
