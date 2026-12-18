# Sortieren von Listen

Listen können "in-place" sortiert werden.

```python
s = [10, 1, 7, 3]
s.sort()                    # [1, 3, 7, 10]

# Reverse order
s = [10, 1, 7, 3]
s.sort(reverse=True)        # [10, 7, 3, 1]

# It works with any ordered data
s = ['foo', 'bar', 'spam']
s.sort()                    # ['bar', 'foo', 'spam']
```

Verwenden Sie `sorted()`, wenn Sie stattdessen eine neue Liste erstellen möchten:

```python
t = sorted(s)               # s unchanged, t holds sorted values
```
