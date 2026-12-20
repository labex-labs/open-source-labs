# Declaración continue

Para omitir un elemento y pasar al siguiente, utiliza la declaración `continue`.

```python
for line in lines:
    if line == '\n':    # Skip blank lines
        continue
    # More statements
    ...
```

Esto es útil cuando el elemento actual no es de interés o debe ser ignorado en el procesamiento.
