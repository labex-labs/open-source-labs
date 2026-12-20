# `__main__`-Prüfung

Es ist üblich, dass Module, die als Hauptskript ausgeführt werden, diese Konvention verwenden:

```python
# prog.py
def main():
    print("Running as the main program")

if __name__ == '__main__':
    main()
```

Die Anweisungen, die innerhalb der `if`-Anweisung eingeschlossen sind, werden zum `main`-Programm.
