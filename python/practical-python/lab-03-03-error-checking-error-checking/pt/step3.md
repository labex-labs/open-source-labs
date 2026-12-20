# Tratamento de Exceções (Exception Handling)

Exceções propagam-se para o primeiro `except` correspondente.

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

Para tratar a exceção, coloque as instruções no bloco `except`. Você pode adicionar quaisquer instruções que desejar para tratar o erro.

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

Após o tratamento, a execução continua com a primeira instrução após o `try-except`.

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
