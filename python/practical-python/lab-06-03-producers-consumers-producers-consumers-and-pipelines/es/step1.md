# Problemas de Productor-Consumidor

Los generadores están estrechamente relacionados con diversas formas de problemas de _productor-consumidor_.

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` produce valores que `for` consume.
