# Das Fangen aller Fehler

`except Exception` fängt die meisten Anwendungsfehler ab, darunter `ValueError`. Ausnahmen wie `KeyboardInterrupt` und `SystemExit` gehören nicht dazu.

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

Im Allgemeinen ist es ein schlechter Gedanke, so etwas zu schreiben, da Sie nicht wissen, warum es fehlgeschlagen ist.
