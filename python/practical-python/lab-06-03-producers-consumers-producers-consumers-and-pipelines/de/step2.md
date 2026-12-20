# Generator-Pipelines

Sie können diesen Aspekt von Generatoren nutzen, um Verarbeitungs-Pipelines aufzubauen (ähnlich wie Unix-Pipes).

_Produzent_ → _Verarbeitung_ → _Verbraucher_

Verarbeitungs-Pipelines haben einen initialen Datenproduzenten, eine Reihe von Zwischenverarbeitungsstufen und einen Endverbraucher.

**Produzent** → _Verarbeitung_ → _Verbraucher_

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

Als Produzent eignet sich ein Generator, eine Liste oder ein anderes iterierbares Objekt. Hier übergibt `yield` jeweils eine Zahl an die nächste Stufe.

_Produzent_ → _Verarbeitung_ → **Verbraucher**

```python
def consumer(s):
    for item in s:
        print(item)
```

Der Verbraucher ist eine for-Schleife. Er bekommt Elemente und verarbeitet sie.

_Produzent_ → **Verarbeitung** → _Verbraucher_

```python
def processing(s):
    for item in s:
        yield item * 2
```

Zwischenverarbeitungsstufen konsumieren und produzieren Elemente gleichzeitig. Sie können den Datenstrom modifizieren. Sie können auch filtern (Elemente ausschließen).

_Produzent_ → _Verarbeitung_ → _Verbraucher_

```python
def producer():
    for item in (1, 2, 3):
        yield item

def processing(s):
    for item in s:
        yield item * 2

def consumer(s):
    for item in s:
        print(item)
```

Code, um die Pipeline aufzusetzen

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

Sie werden feststellen, dass die Daten sukzessive durch die verschiedenen Funktionen fließen.

Für diese Übung sollte das Programm `stocksim.py` immer noch im Hintergrund laufen. Sie werden die Funktion `follow()`, die Sie im vorherigen Abschnitt geschrieben haben, verwenden.
