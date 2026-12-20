# Problèmes producteur-consommateur

Les générateurs sont étroitement liés à diverses formes de problèmes _producteur-consommateur_.

```python
# Producer
def produce_lines(lines):
    for line in lines:
        yield line

# Consumer
for line in produce_lines(["first", "second"]):
    print(line)
```

`yield` génère des valeurs que `for` consomme.
