# Propiedades

Existe un enfoque alternativo al patrón anterior.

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

El acceso a atributos normales ahora activa los métodos getter y setter debajo de `@property` y `@shares.setter`.

```python
>>> s = Stock('IBM', 50, 91.1)
>>> s.shares         # Triggers @property
50
>>> s.shares = 75    # Triggers @shares.setter
>>>
```

El código que usa `s.shares` puede seguir igual. Cada asignación a `self.shares` llama al setter, incluida la que se hace en `__init__()`.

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

A menudo hay confusión entre una propiedad y el uso de nombres privados. Aunque una propiedad utiliza internamente un nombre privado como `_shares`, el resto de la clase (no la propiedad) puede continuar utilizando un nombre como `shares`.

Las propiedades también son útiles para atributos de datos calculados.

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

Esto te permite omitir los paréntesis adicionales, ocultando el hecho de que en realidad es un método:

```python
>>> s = Stock('GOOG', 100, 490.1)
>>> s.shares # Instance variable
100
>>> s.cost   # Computed Value
49010.0
>>>
```
