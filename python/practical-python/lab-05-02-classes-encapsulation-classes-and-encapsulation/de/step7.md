# Eigenschaften

Es gibt einen alternativen Ansatz zum vorherigen Muster.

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

Der normale Attribut-Zugriff löst jetzt die Getter- und Setter-Methoden unter `@property` und `@shares.setter` aus.

```python
>>> s = Stock('IBM', 50, 91.1)
>>> s.shares         # Triggers @property
50
>>> s.shares = 75    # Triggers @shares.setter
>>>
```

Code, der `s.shares` verwendet, kann unverändert bleiben. Jede Zuweisung an `self.shares` ruft den Setter auf, auch die in `__init__()`.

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

Es besteht oft Verwirrung zwischen einer Eigenschaft und der Verwendung privater Namen. Obwohl eine Eigenschaft intern einen privaten Namen wie `_shares` verwendet, kann der Rest der Klasse (nicht die Eigenschaft) weiterhin einen Namen wie `shares` verwenden.

Eigenschaften sind auch nützlich für berechnete Datenattribute.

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

Dies ermöglicht es Ihnen, die zusätzlichen Klammern zu weglassen und die Tatsache zu verbergen, dass es tatsächlich eine Methode ist:

```python
>>> s = Stock('GOOG', 100, 490.1)
>>> s.shares # Instance variable
100
>>> s.cost   # Computed Value
49010.0
>>>
```
