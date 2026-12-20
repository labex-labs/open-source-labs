# Capturer toutes les erreurs

`except Exception` intercepte la plupart des erreurs de l’application, dont `ValueError`. Des exceptions comme `KeyboardInterrupt` et `SystemExit` lui échappent.

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

En général, écrire du code de cette manière est une mauvaise idée car vous n'aurez aucune idée du pourquoi de son échec.
