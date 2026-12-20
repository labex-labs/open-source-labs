# Estilo de abajo hacia arriba

Las funciones se tratan como bloques de construcción. Los bloques más pequeños/simples van primero.

```python
# myprogram.py
def foo(x):
    ...

def bar(x):
    ...
    foo(x)          # Defined above
    ...

def spam(x):
    ...
    bar(x)          # Defined above
    ...

spam(42)            # Code that uses the functions appears at the end
```

Las funciones posteriores se basan en las funciones anteriores. Una vez más, esto solo es un punto de estilo. Lo único que importa en el programa anterior es que la llamada a `spam(42)` vaya al final.
