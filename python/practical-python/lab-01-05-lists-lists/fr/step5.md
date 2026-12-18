# Tri des listes

La méthode `sort()` trie une liste « sur place » :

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

Pour obtenir une nouvelle liste triée sans modifier la liste d'origine, utilisez plutôt `sorted()` :

```python
t = sorted(s)               # s unchanged, t holds sorted values
```
