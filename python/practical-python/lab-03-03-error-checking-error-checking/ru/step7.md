# Захват всех ошибок

`except Exception` перехватывает большинство ошибок приложения, включая `ValueError`. Исключения `KeyboardInterrupt` и `SystemExit` в эту группу не входят.

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

В целом, писать код таким образом - плохая идея, потому что вы не поймете, почему он не выполнился.
