# Controlando Símbolos Exportados com `__all__`

Nesta etapa, você definirá os nomes públicos de três módulos e os reexportará pelo pacote.

## O que é `__all__`?

Quando um módulo define `__all__`, uma importação com curinga usa os nomes dessa lista. Isso não impede que outros nomes sejam importados explicitamente.

## Modificando cada submódulo

No WebIDE, adicione uma declaração perto do início de cada arquivo existente. Preserve as importações e definições do arquivo. Em `structly/structure.py`, exporte a classe base.

```python
__all__ = ['Structure']
```

Em `structly/reader.py`, exporte as duas funções de leitura definidas nesse arquivo. Incluir um nome inexistente faria a importação com curinga falhar.

```python
__all__ = ['read_csv_as_instances', 'read_csv_as_dicts']
```

Em `structly/tableformat.py`, exporte a função de fábrica e a função de impressão.

```python
__all__ = ['create_formatter', 'print_table']
```

## Importações unificadas em `__init__.py`

Salve o código a seguir em `structly/__init__.py`. O ponto inicial indica um módulo dentro deste pacote.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *
```

## Testando as alterações

Crie `~/project/test_structly.py` com o código a seguir.

```python
# A simple test to verify our imports work correctly

from structly import Structure
from structly import read_csv_as_instances
from structly import create_formatter, print_table

print("Successfully imported all required symbols!")
```

Execute o teste no terminal.

```bash
cd ~/project
python3 test_structly.py
```

O resultado esperado é `Successfully imported all required symbols!`. Se faltar algum nome, compare as declarações com os nomes das funções nos arquivos fornecidos.
