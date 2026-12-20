# Capturando Todos os Erros (Catching All Errors)

`except Exception` captura a maioria dos erros da aplicação, inclusive `ValueError`. Exceções como `KeyboardInterrupt` e `SystemExit` ficam fora desse grupo.

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

Em geral, escrever código assim é uma má ideia porque você não terá ideia do porquê falhou.
