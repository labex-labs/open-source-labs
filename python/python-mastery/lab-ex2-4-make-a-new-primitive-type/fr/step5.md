# Ajout de conversions de type

`MutInt` prend maintenant en charge l'addition et les comparaisons, mais pas encore les conversions intégrées `int()` et `float()`. Ajoutons les méthodes qui permettent d'utiliser l'objet dans ces contextes.

1. Ouvrez `mutint.py` dans le WebIDE et remplacez son contenu par le code suivant :

```python
# mutint.py

from functools import total_ordering

@total_ordering
class MutInt:
    """
    A mutable integer class that allows its value to be modified after creation.
    """
    __slots__ = ['value']

    def __init__(self, value):
        """Initialize with an integer value."""
        self.value = value

    def __str__(self):
        """Return a string representation for printing."""
        return str(self.value)

    def __repr__(self):
        """Return a developer - friendly string representation."""
        return f'MutInt({self.value!r})'

    def __format__(self, fmt):
        """Support string formatting with format specifications."""
        return format(self.value, fmt)

    def __add__(self, other):
        """Handle addition: self + other."""
        if isinstance(other, MutInt):
            return MutInt(self.value + other.value)
        elif isinstance(other, int):
            return MutInt(self.value + other)
        else:
            return NotImplemented

    def __radd__(self, other):
        """Handle reversed addition: other + self."""
        return self.__add__(other)

    def __iadd__(self, other):
        """Handle in - place addition: self += other."""
        if isinstance(other, MutInt):
            self.value += other.value
            return self
        elif isinstance(other, int):
            self.value += other
            return self
        else:
            return NotImplemented

    def __eq__(self, other):
        """Handle equality comparison: self == other."""
        if isinstance(other, MutInt):
            return self.value == other.value
        elif isinstance(other, int):
            return self.value == other
        else:
            return NotImplemented

    def __lt__(self, other):
        """Handle less - than comparison: self < other."""
        if isinstance(other, MutInt):
            return self.value < other.value
        elif isinstance(other, int):
            return self.value < other
        else:
            return NotImplemented

    def __int__(self):
        """Convert to int."""
        return self.value

    def __float__(self):
        """Convert to float."""
        return float(self.value)

    __index__ = __int__  # Support array indexing and other operations requiring an index

    def __lshift__(self, other):
        """Handle left shift: self << other."""
        if isinstance(other, MutInt):
            return MutInt(self.value << other.value)
        elif isinstance(other, int):
            return MutInt(self.value << other)
        else:
            return NotImplemented

    def __rlshift__(self, other):
        """Handle reversed left shift: other << self."""
        if isinstance(other, int):
            return MutInt(other << self.value)
        else:
            return NotImplemented
```

Nous ajoutons cinq méthodes à `MutInt`. La conversion `int()` appelle `__int__()` pour récupérer la valeur entière d’un objet `MutInt`, tandis que `float()` appelle `__float__()` pour produire un flottant. Si `a` est un objet `MutInt`, ces méthodes permettent donc de convertir `a` en entier ou en nombre à virgule flottante.

1. `__int__()` est appelée par `int(a)` pour convertir un objet `MutInt` en entier.
2. `__float__()` est appelée par `float(a)` pour produire un nombre à virgule flottante.
3. `__index__()` fournit un entier aux opérations qui exigent un index, par exemple l'indexation et le découpage de listes, le calcul de longueur en bits et les fonctions `hex()`, `oct()` et `bin()`.
4. `__lshift__()` traite l'opérateur de décalage à gauche `<<` lorsque `MutInt` est à gauche.
5. `__rlshift__()` traite le décalage lorsque `MutInt` est à droite, comme dans `1 << a`.

Ici, `__index__` est défini comme `__int__`, car la valeur interne peut servir directement d'index entier. Les deux méthodes de décalage permettent aux objets de participer aux opérations de décalage binaire.

2. Créez `test_conversions.py` pour tester ces méthodes :

```python
# test_conversions.py

from mutint import MutInt

# Create a MutInt object
a = MutInt(3)

# Test conversions
print(f"int(a): {int(a)}")
print(f"float(a): {float(a)}")

# Test using as an index
names = ['Dave', 'Guido', 'Paula', 'Thomas', 'Lewis']
print(f"names[a]: {names[a]}")

# Test using in bit operations (requires __index__)
print(f"1 << a: {1 << a}")  # Shift left by 3

# Test hex/oct/bin functions (requires __index__)
print(f"hex(a): {hex(a)}")
print(f"oct(a): {oct(a)}")
print(f"bin(a): {bin(a)}")

# Modify and test again
a.value = 4
print(f"\nAfter changing value to 4:")
print(f"int(a): {int(a)}")
print(f"names[a]: {names[a]}")
```

3. Exécutez le script :

```bash
python3 /home/labex/project/test_conversions.py
```

Vous devez obtenir une sortie semblable à celle-ci :

```
int(a): 3
float(a): 3.0
names[a]: Thomas
1 << a: 8
hex(a): 0x3
oct(a): 0o3
bin(a): 0b11

After changing value to 4:
int(a): 4
names[a]: Lewis
```

`MutInt` peut maintenant être converti en types Python standard et utilisé là où un index entier est requis. La méthode `__index__()` permet notamment l'indexation, les opérations binaires et les fonctions `hex()`, `oct()` et `bin()`.

Avec ces ajouts, `MutInt` fonctionne dans de nombreux contextes qui attendent un entier, tout en restant mutable.

## Implémentation complète de MutInt

Voici la classe complète avec les fonctionnalités ajoutées :

```python
# mutint.py

from functools import total_ordering

@total_ordering
class MutInt:
    """
    A mutable integer class that allows its value to be modified after creation.
    """
    __slots__ = ['value']

    def __init__(self, value):
        """Initialize with an integer value."""
        self.value = value

    def __str__(self):
        """Return a string representation for printing."""
        return str(self.value)

    def __repr__(self):
        """Return a developer - friendly string representation."""
        return f'MutInt({self.value!r})'

    def __format__(self, fmt):
        """Support string formatting with format specifications."""
        return format(self.value, fmt)

    def __add__(self, other):
        """Handle addition: self + other."""
        if isinstance(other, MutInt):
            return MutInt(self.value + other.value)
        elif isinstance(other, int):
            return MutInt(self.value + other)
        else:
            return NotImplemented

    def __radd__(self, other):
        """Handle reversed addition: other + self."""
        return self.__add__(other)

    def __iadd__(self, other):
        """Handle in - place addition: self += other."""
        if isinstance(other, MutInt):
            self.value += other.value
            return self
        elif isinstance(other, int):
            self.value += other
            return self
        else:
            return NotImplemented

    def __eq__(self, other):
        """Handle equality comparison: self == other."""
        if isinstance(other, MutInt):
            return self.value == other.value
        elif isinstance(other, int):
            return self.value == other
        else:
            return NotImplemented

    def __lt__(self, other):
        """Handle less - than comparison: self < other."""
        if isinstance(other, MutInt):
            return self.value < other.value
        elif isinstance(other, int):
            return self.value < other
        else:
            return NotImplemented

    def __int__(self):
        """Convert to int."""
        return self.value

    def __float__(self):
        """Convert to float."""
        return float(self.value)

    __index__ = __int__  # Support array indexing and other operations requiring an index

    def __lshift__(self, other):
        """Handle left shift: self << other."""
        if isinstance(other, MutInt):
            return MutInt(self.value << other.value)
        elif isinstance(other, int):
            return MutInt(self.value << other)
        else:
            return NotImplemented

    def __rlshift__(self, other):
        """Handle reversed left shift: other << self."""
        if isinstance(other, int):
            return MutInt(other << self.value)
        else:
            return NotImplemented
```

Cette implémentation couvre les principaux éléments d'un type numérique personnalisé. Vous pourriez la compléter avec d'autres méthodes, par exemple pour la soustraction, la multiplication ou la division.

La classe `MutInt` fournit aussi `__index__()` pour les opérations d’indexation. `__lshift__()` implémente `<<` lorsque `MutInt` est l’opérande de gauche ; `__rlshift__()` gère `MutInt` à droite. Ainsi, `MutInt` est utilisable pour l’indexation et les décalages.

La méthode `__index__` permet à `MutInt` d’être utilisé comme index. `__lshift__` implémente le décalage `<<`, tandis que `__rlshift__` gère l’opérande `MutInt` à droite.
