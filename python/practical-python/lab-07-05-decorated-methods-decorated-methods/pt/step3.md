# Métodos de Classe

`@classmethod` é usado para definir métodos de classe. Um método de classe é um método que recebe o objeto _classe_ como o primeiro parâmetro, em vez da instância.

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

Métodos de classe são frequentemente usados como uma ferramenta para definir construtores alternativos.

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

Métodos de classe resolvem alguns problemas complexos com recursos como herança.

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
