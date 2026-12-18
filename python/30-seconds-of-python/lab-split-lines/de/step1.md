# In Zeilen aufteilen

Schreiben Sie eine Funktion namens `split_lines(s)`, die einen mehrzeiligen String `s` als Eingabe nimmt und eine Liste einzelner Zeilen zurückgibt. Ihre Funktion sollte den String an jedem Zeilenumbruch (`\n`) aufteilen und eine Liste der resultierenden Zeilen zurückgeben.

```python
def split_lines(s):
  return s.split('\n')
```

```python
split_lines('This\nis a\nmultiline\nstring.\n')
# ['This', 'is a', 'multiline', 'string.' , '']
```
