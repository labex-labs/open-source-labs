# Verificación de `__main__`

Es una práctica estándar para los módulos que se ejecutan como un script principal utilizar esta convención:

```python
# prog.py
def main():
    print("Running as the main program")

if __name__ == '__main__':
    main()
```

Las declaraciones incluidas dentro de la instrucción `if` se convierten en el _programa principal_.
