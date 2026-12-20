# Produzent-Verbraucher-Probleme

Generatoren stehen in enger Beziehung zu verschiedenen Formen von _Produzent-Verbraucher_-Problemen.

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` erzeugt Werte, die `for` verbraucht.
