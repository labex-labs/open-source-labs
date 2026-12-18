# Explorando as Importações Circulares

Nesta etapa, você vai reproduzir uma importação circular e restaurar a ordem funcional. Execute os comandos a seguir dentro de `~/project/structly`. Importe diretamente o pacote `tableformat` para testá-lo sem depender do pacote externo nem do arquivo de dados do portfólio.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

O resultado esperado é uma linha com `IBM`, `50` e `91.1`. No WebIDE, abra `structly/tableformat/formatter.py`. Mova estas três linhas para logo abaixo da importação de `abc`. Remova-as da posição original e salve o arquivo.

```python
from .formats.text import TextTableFormatter
from .formats.csv import CSVTableFormatter
from .formats.html import HTMLTableFormatter
```

Inicie um interpretador novo repetindo o teste.

```bash
python3 -c "from tableformat import create_formatter; create_formatter('text').row(['IBM', 50, 91.1])"
```

O resultado esperado é um `ImportError` que mencione `TableFormatter` e um módulo parcialmente inicializado. O Python já criou um objeto de módulo para `formatter.py`, mas a execução ainda não chegou à definição da classe quando `text.py` tenta importá-la.

Mova as três linhas de volta para depois da definição completa da classe `TableFormatter` e antes de `class ColumnFormatMixin`. Salve o arquivo e execute o mesmo comando novamente. Continue quando a linha com os dados das ações da IBM aparecer outra vez.
