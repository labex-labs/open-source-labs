# Compreendendo o Problema de Importação

Nesta etapa, você vai rastrear as dependências de um pacote Python. No WebIDE, abra o terminal e use a raiz do projeto para inspecionar os arquivos. A pasta `structly` contém o pacote `tableformat`.

```bash
cd ~/project
ls structly/tableformat
cat structly/tableformat/formatter.py
cat structly/tableformat/formats/text.py
```

Em `formatter.py`, localize `class TableFormatter(ABC)` e as três importações abaixo dessa classe. Os mixins são definidos nesse mesmo arquivo. Em `formats/text.py`, procure a importação de `TableFormatter` do módulo pai.

```python
from ..formatter import TableFormatter
```

O formatador de texto precisa que a classe base já exista quando o Python define a subclasse. O que acontece se o módulo pai tentar carregar o formatador de texto antes de definir essa classe?
