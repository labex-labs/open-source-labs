# Implementando o Registro de Subclasses

Nesta etapa, você vai substituir a lógica de seleção por um dicionário de classes de formatadores. Inspecione o nome do módulo em um processo novo.

```bash
cd ~/project/structly
python3 -c "from tableformat.formats.text import TextTableFormatter; print(TextTableFormatter.__module__); print(TextTableFormatter.__module__.split('.')[-1])"
```

O resultado esperado é `tableformat.formats.text` e, em seguida, `text`. Em `structly/tableformat/formatter.py`, substitua somente a classe `TableFormatter`. Por enquanto, mantenha as três importações abaixo dela.

```python
class TableFormatter(ABC):
    _formats = {}

    def __init_subclass__(cls):
        super().__init_subclass__()
        name = cls.__module__.split('.')[-1]
        if cls.__module__.startswith(f'{__package__}.formats.'):
            TableFormatter._formats[name] = cls

    @abstractmethod
    def headings(self, headers):
        pass

    @abstractmethod
    def row(self, rowdata):
        pass
```

O Python chama `__init_subclass__` quando uma subclasse é definida. Use o último componente do nome do módulo como chave. A verificação do módulo exclui as subclasses temporárias criadas pelos mixins deste arquivo.

Substitua a função `create_formatter` existente por esta versão e salve o arquivo.

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    formatter_cls = TableFormatter._formats.get(name)
    if not formatter_cls:
        raise RuntimeError('Unknown format %s' % name)

    if column_formats:
        class formatter_cls(ColumnFormatMixin, formatter_cls):
            formats = column_formats

    if upper_headers:
        class formatter_cls(UpperHeadersMixin, formatter_cls):
            pass

    return formatter_cls()
```

Inspecione os nomes registrados e teste uma linha.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1])"
```

Procure `['csv', 'html', 'text']`, seguido pela linha com os dados das ações da IBM. Os três módulos ainda são carregados na inicialização porque as importações abaixo da classe base continuam presentes.
