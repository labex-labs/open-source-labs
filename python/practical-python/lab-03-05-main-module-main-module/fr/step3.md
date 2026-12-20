# Vérification de `__main__`

Il est une pratique standard pour les modules exécutés en tant que script principal d'utiliser cette convention :

```python
# prog.py
def main():
    print("Running as the main program")

if __name__ == '__main__':
    main()
```

Les instructions incluses à l'intérieur de l'instruction `if` deviennent le _programme principal_.
