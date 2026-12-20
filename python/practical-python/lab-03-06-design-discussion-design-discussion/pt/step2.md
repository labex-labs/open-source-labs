# Ideia Profunda: "Duck Typing"

[Duck Typing](https://en.wikipedia.org/wiki/Duck_typing) é um conceito de programação de computadores para determinar se um objeto pode ser usado para um propósito específico. É uma aplicação do [teste do pato](https://en.wikipedia.org/wiki/Duck_test).

> Se parece com um pato, nada como um pato e grasna como um pato, então provavelmente é um pato.

A segunda versão de `read_data()` aceita qualquer iterável que forneça linhas de CSV como strings. As linhas podem vir de um arquivo ou de outra fonte.

```python
import csv

def read_data(lines):
    records = []
    for row in csv.reader(lines):
        records.append(row)
    return records
```

Experimente os dois arquivos da carteira e uma lista de strings. Cada fonte fornece linhas de texto CSV. O exemplo comentado lê a entrada padrão até o fim do fluxo.

```python
import gzip
import sys

# Try each input separately with a matching data source.
with open('portfolio.csv', newline='') as lines:
    data = read_data(lines)

with gzip.open('portfolio.csv.gz', 'rt', newline='') as lines:
    data = read_data(lines)

# Read standard input until end-of-file.
# data = read_data(sys.stdin)

# A list of strings works too.
lines = ['ACME,50,91.1', 'IBM,75,123.45']
data = read_data(lines)
```

Há considerável flexibilidade com este design.

_Pergunta: Devemos abraçar ou lutar contra essa flexibilidade?_
