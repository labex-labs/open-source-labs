# Exercice 6.11 : Filtrer des données

Écrivez une fonction qui filtre des données. Par exemple :

```python
# ticker.py
...

def filter_symbols(rows, names):
    for row in rows:
        if row['name'] in names:
            yield row
```

Utilisez cela pour filtrer les actions uniquement celles de votre portefeuille :

```python
import report
import ticker
import follow
portfolio = report.read_portfolio('portfolio.csv')
rows = ticker.parse_stock_data(follow.follow('stocklog.csv'))
rows = ticker.filter_symbols(rows, {stock.name for stock in portfolio})
for row in rows:
    print(row)
```
