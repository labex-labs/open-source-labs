# Методы класса

`@classmethod` используется для определения методов класса. Метод класса - это метод, который получает объект _класса_ в качестве первого параметра вместо экземпляра.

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

Методы класса чаще всего используются в качестве инструмента для определения альтернативных конструкторов.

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

Методы класса решают некоторые сложные проблемы с такими функциями, как наследование.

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
