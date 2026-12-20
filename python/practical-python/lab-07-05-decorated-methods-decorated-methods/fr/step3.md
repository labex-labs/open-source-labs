# Méthodes de classe

`@classmethod` est utilisé pour définir des méthodes de classe. Une méthode de classe est une méthode qui reçoit l'objet _classe_ en tant que premier paramètre au lieu de l'instance.

```python
class Foo:
    def bar(self):
        print(self)
    @classmethod
    def spam(cls):
        print(cls)

f = Foo()
f.bar()     # Prints the instance, including its memory address
Foo.spam()  # Prints the class, e.g. <class '__main__.Foo'>
```

Les méthodes de classe sont le plus souvent utilisées comme outil pour définir des constructeurs alternatifs.

```python
import time

class Date:
    def __init__(self, year, month, day):
        self.year = year
        self.month = month
        self.day = day

    @classmethod
    def today(cls):
        tm = time.localtime()
        return cls(tm.tm_year, tm.tm_mon, tm.tm_mday)

d = Date.today()
```

Les méthodes de classe résolvent certains problèmes complexes liés aux fonctionnalités telles que l'héritage.

```python
import time

class Date:
    def __init__(self, year, month, day):
        self.year = year
        self.month = month
        self.day = day

    @classmethod
    def today(cls):
        tm = time.localtime()
        return cls(tm.tm_year, tm.tm_mon, tm.tm_mday)

class NewDate(Date):
    ...

d = NewDate.today()
print(type(d).__name__)  # NewDate
```
