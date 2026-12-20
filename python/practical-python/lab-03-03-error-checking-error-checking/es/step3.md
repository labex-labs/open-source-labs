# Manejo de Excepciones

Las excepciones se propagan hasta el primer `except` que coincide.

```python
def grok():
    ...
    raise RuntimeError('Whoa!')   # Exception raised here

def spam():
    grok()                        # Call that will raise exception

def bar():
    try:
        spam()
    except RuntimeError as e:     # Exception caught here
        print("Handled in bar:", e)

def foo():
    try:
        bar()
    except RuntimeError as e:     # Exception does NOT arrive here
        print("Handled in foo:", e)

foo()
```

Para manejar la excepción, coloca las instrucciones en el bloque `except`. Puedes agregar cualquier instrucción que desees para manejar el error.

```python
def grok():
    raise RuntimeError('Whoa!')

def bar():
    try:
        grok()
    except RuntimeError as e:
        print("Caught:", e)

bar()
```

Después de manejar la excepción, la ejecución continúa con la primera instrucción después del `try-except`.

```python
def grok():
    raise RuntimeError('Whoa!')

def bar():
    try:
        grok()
    except RuntimeError as e:
        print("Caught:", e)
    print("Continuing after the handler")

bar()
```
