# Verificação `__main__`

É prática padrão para módulos que são executados como um script principal usar esta convenção:

```python
# prog.py
def main():
    print("Running as the main program")

if __name__ == '__main__':
    main()
```

As instruções contidas dentro da declaração `if` se tornam o programa _main_.
