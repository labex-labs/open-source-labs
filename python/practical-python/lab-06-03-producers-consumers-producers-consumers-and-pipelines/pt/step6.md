# Exercício 6.11: Filtrando dados

Escreva uma função que filtre dados. Por exemplo:

```python
# ticker.py
...

def filter_symbols(rows, names):
    for row in rows:
        if row['name'] in names:
            yield row
```

Use isso para filtrar ações apenas para aquelas em seu portfólio:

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
