# Capturando todos los errores

`except Exception` captura la mayoría de los errores de la aplicación, incluido `ValueError`. Algunas excepciones, como `KeyboardInterrupt` y `SystemExit`, quedan fuera de este grupo.

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

En general, escribir código así es una mala idea porque no tendrás idea de por qué falló.
