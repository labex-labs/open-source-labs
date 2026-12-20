# `__main__` check

It is standard practice for modules that run as a main script to use this convention:

```python
# prog.py
def main():
    print("Running as the main program")

if __name__ == '__main__':
    main()
```

Statements enclosed inside the `if` statement become the _main_ program.
