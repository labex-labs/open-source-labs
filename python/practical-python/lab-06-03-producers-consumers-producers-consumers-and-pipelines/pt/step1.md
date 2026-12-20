# Problemas Produtor-Consumidor (Producer-Consumer Problems)

Geradores estão intimamente relacionados a várias formas de problemas _produtor-consumidor_ (producer-consumer).

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` produz valores que o `for` consome.
