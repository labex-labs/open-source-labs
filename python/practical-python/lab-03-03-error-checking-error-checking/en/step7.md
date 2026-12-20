# Catching All Errors

An `except Exception` handler catches most application errors, including `ValueError`. Exceptions such as `KeyboardInterrupt` and `SystemExit` fall outside this group.

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

In general, writing code like that is a bad idea because you'll have no idea why it failed.
