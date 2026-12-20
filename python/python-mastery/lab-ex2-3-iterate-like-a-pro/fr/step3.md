# Expressions génératrices et efficacité mémoire

Dans cette étape, nous allons explorer les expressions génératrices. Elles sont incroyablement utiles lorsque vous travaillez avec de grands ensembles de données en Python. Elles peuvent rendre votre code beaucoup plus efficace en termes de mémoire, ce qui est crucial lorsque vous manipulez de grandes quantités de données.

## Comprendre les expressions génératrices

Une expression génératrice est similaire à une compréhension de liste, mais il y a une différence clé. Lorsque vous utilisez une compréhension de liste, Python crée une liste avec tous les résultats d'un coup. Cela peut prendre beaucoup de mémoire, surtout si vous travaillez avec un grand ensemble de données. En revanche, une expression génératrice produit les résultats un par un au fur et à mesure qu'ils sont nécessaires. Cela signifie qu'elle n'a pas besoin de stocker tous les résultats en mémoire d'un coup, ce qui peut économiser une quantité significative de mémoire.

Regardons un exemple simple pour voir comment cela fonctionne :

```python
# Start a new Python session if needed
# python3

# List comprehension (creates a list in memory)
nums = [1, 2, 3, 4, 5]
squares_list = [x*x for x in nums]
print(squares_list)

# Generator expression (creates a generator object)
squares_gen = (x*x for x in nums)
print(squares_gen)  # This doesn't print the values, just the generator object

# Iterate through the generator to get values
for n in squares_gen:
    print(n)
```

Lorsque vous exécutez ce code, vous verrez la sortie suivante :

```
[1, 4, 9, 16, 25]
<generator object <genexpr> at 0x7f...>
1
4
9
16
25
```

Une chose importante à noter sur les générateurs est qu'ils ne peuvent être itérés qu'une seule fois. Une fois que vous avez parcouru toutes les valeurs d'un générateur, il est épuisé et vous ne pouvez plus obtenir les valeurs.

```python
# Try to iterate again over the same generator
for n in squares_gen:
    print(n)  # Nothing will be printed, as the generator is already exhausted
```

Vous pouvez également obtenir manuellement les valeurs d'un générateur une par une en utilisant la fonction `next()`.

```python
# Create a fresh generator
squares_gen = (x*x for x in nums)

# Get values one by one
print(next(squares_gen))  # 1
print(next(squares_gen))  # 4
print(next(squares_gen))  # 9
```

Lorsqu'il n'y a plus de valeurs dans le générateur, l'appel de `next()` lèvera une exception `StopIteration`.

## Fonctions génératrices avec `yield`

Pour une logique de génération plus complexe, vous pouvez écrire des fonctions génératrices en utilisant l'instruction `yield`. Une fonction génératrice est un type spécial de fonction qui utilise `yield` pour retourner des valeurs une par une au lieu de retourner un seul résultat d'un coup.

```python
def squares(nums):
    for x in nums:
        yield x*x

# Use the generator function
for n in squares(nums):
    print(n)
```

Lorsque vous exécutez ce code, vous verrez la sortie suivante :

```
1
4
9
16
25
```

## Réduire l'utilisation de mémoire avec les expressions génératrices

Maintenant, voyons comment les expressions génératrices peuvent économiser de la mémoire lorsqu'elles sont utilisées avec de grands ensembles de données. Nous allons utiliser le fichier de données des bus CTA, qui est assez volumineux.

```bash
cd /home/labex/project
unzip ctabus.csv.zip && rm ctabus.csv.zip
```

Tout d'abord, essayons une approche gourmande en mémoire :

```python
import tracemalloc
tracemalloc.start()

import readrides
rows = readrides.read_rides_as_dicts('ctabus.csv')
rt22 = [row for row in rows if row['route'] == '22']
max_row = max(rt22, key=lambda row: int(row['rides']))
print(max_row)

# Check memory usage
current, peak = tracemalloc.get_traced_memory()
print(f"Current memory usage: {current / 1024 / 1024:.2f} MB")
print(f"Peak memory usage: {peak / 1024 / 1024:.2f} MB")
```

Maintenant, quittez Python et redémarrez - le pour comparer avec une approche basée sur les générateurs :

```bash
exit() python3
```

```python
import tracemalloc
tracemalloc.start()

import csv
f = open('ctabus.csv')
f_csv = csv.reader(f)
headers = next(f_csv)

# Use generator expressions for all operations
rows = (dict(zip(headers, row)) for row in f_csv)
rt22 = (row for row in rows if row['route'] == '22')
max_row = max(rt22, key=lambda row: int(row['rides']))
print(max_row)

# Check memory usage
current, peak = tracemalloc.get_traced_memory()
print(f"Current memory usage: {current / 1024 / 1024:.2f} MB")
print(f"Peak memory usage: {peak / 1024 / 1024:.2f} MB")
```

Vous devriez remarquer une différence significative dans l'utilisation de mémoire entre ces deux approches. L'approche basée sur les générateurs traite les données de manière incrémentielle sans charger tout en mémoire d'un coup, ce qui est beaucoup plus efficace en termes de mémoire.

## Expressions génératrices avec des fonctions de réduction

Les expressions génératrices sont particulièrement utiles lorsqu'elles sont combinées avec des fonctions telles que `sum()`, `min()`, `max()`, `any()` et `all()` qui traitent une séquence entière et produisent un seul résultat.

Regardons quelques exemples :

```python
from readport import read_portfolio
portfolio = read_portfolio('portfolio.csv')

# Calculate the total value of the portfolio
total_value = sum(s['shares']*s['price'] for s in portfolio)
print(f"Total portfolio value: {total_value}")

# Find the minimum number of shares in any holding
min_shares = min(s['shares'] for s in portfolio)
print(f"Minimum shares in any holding: {min_shares}")

# Check if any stock is IBM
has_ibm = any(s['name'] == 'IBM' for s in portfolio)
print(f"Portfolio contains IBM: {has_ibm}")

# Check if all stocks are IBM
all_ibm = all(s['name'] == 'IBM' for s in portfolio)
print(f"All stocks are IBM: {all_ibm}")

# Count IBM shares
ibm_shares = sum(s['shares'] for s in portfolio if s['name'] == 'IBM')
print(f"Total IBM shares: {ibm_shares}")
```

Les expressions génératrices sont également utiles pour les opérations sur les chaînes de caractères. Voici comment joindre les valeurs d'un tuple :

```python
s = ('GOOG', 100, 490.10)
# This would fail: ','.join(s)
# Use a generator expression to convert all items to strings
joined = ','.join(str(x) for x in s)
print(joined)  # Output: 'GOOG,100,490.1'
```

L'avantage clé de l'utilisation d'expressions génératrices dans ces exemples est qu'aucune liste intermédiaire n'est créée, ce qui entraîne un code plus efficace en termes de mémoire.
