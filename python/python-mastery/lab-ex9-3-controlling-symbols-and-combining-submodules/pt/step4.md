# Dividindo Módulos para Organizar Melhor o Código

Nesta etapa, você transformará o módulo de formatação em um pacote, mantendo estável o caminho de importação usado por quem o chama.

À medida que os projetos Python crescem, um único arquivo de módulo pode ficar grande e conter vários componentes relacionados, mas distintos. Nesse caso, é uma boa prática dividi-lo em um pacote com submódulos. Isso deixa o código mais organizado, fácil de manter e escalável.

## Entendendo a estrutura atual

O módulo `tableformat.py` é um exemplo de arquivo grande. Ele contém várias classes de formatadores, cada uma responsável por formatar os dados de uma maneira:

- `TableFormatter` (classe base): define a estrutura e os métodos que as outras classes herdam e implementam.
- `TextTableFormatter`: formata os dados como texto simples.
- `CSVTableFormatter`: formata os dados no formato CSV (valores separados por vírgula).
- `HTMLTableFormatter`: formata os dados no formato HTML (linguagem de marcação de hipertexto).

Vamos reorganizar esse módulo em um pacote com arquivos separados para cada tipo de formatador. Assim, o código ficará mais modular e fácil de gerenciar.

## Etapa 1: Inspecionar o módulo

Use um processo Python novo para cada teste, evitando reutilizar módulos importados anteriormente.

```bash
cd ~/project/structly
ls tableformat.py
```

## Etapa 2: Criar a nova estrutura do pacote

Agora vamos criar a estrutura de diretórios do pacote: um diretório `tableformat` e, dentro dele, um subdiretório `formats`.

```bash
mkdir -p tableformat/formats
```

O comando `mkdir` cria diretórios. A opção `-p` (pais) cria também os diretórios pai necessários. Assim, se `tableformat` ainda não existir, ele será criado antes de `formats`.

## Etapa 3: Mover e renomear o arquivo original

Em seguida, mova o arquivo original `tableformat.py` para a nova estrutura e renomeie-o para `formatter.py`.

```bash
mv tableformat.py tableformat/formatter.py
```

O comando `mv` move ou renomeia arquivos. Neste caso, ele coloca `tableformat.py` no diretório `tableformat` com o nome `formatter.py`.

## Etapa 4: Dividir o código em arquivos separados

Agora, crie os arquivos de cada formatador e coloque neles o código correspondente.

### 1. Criar o arquivo do formatador base

Abra `tableformat/formatter.py` depois de movê-lo. Substitua todo o conteúdo pela implementação compacta abaixo, preparada para este exercício. Ela cobre os três formatos simples usados no teste e omite os argumentos opcionais de formatação da versão original.

```python
# Base TableFormatter class and utility functions

__all__ = ['TableFormatter', 'print_table', 'create_formatter']

class TableFormatter:
    def headings(self, headers):
        '''
        Emit table headings.
        '''
        raise NotImplementedError()

    def row(self, rowdata):
        '''
        Emit a single row of table data.
        '''
        raise NotImplementedError()

def print_table(objects, columns, formatter):
    '''
    Make a nicely formatted table from a list of objects and attribute names.
    '''
    formatter.headings(columns)
    for obj in objects:
        rowdata = [getattr(obj, name) for name in columns]
        formatter.row(rowdata)

def create_formatter(fmt):
    '''
    Create an appropriate formatter given an output format name.
    '''
    if fmt == 'text':
        from .formats.text import TextTableFormatter
        return TextTableFormatter()
    elif fmt == 'csv':
        from .formats.csv import CSVTableFormatter
        return CSVTableFormatter()
    elif fmt == 'html':
        from .formats.html import HTMLTableFormatter
        return HTMLTableFormatter()
    else:
        raise ValueError(f'Unknown format {fmt}')
```

A variável `__all__` define quais símbolos são importados por `from module import *`. Aqui, somente `TableFormatter`, `print_table` e `create_formatter` serão exportados.

A classe `TableFormatter` é a classe base dos outros formatadores e define os métodos `headings` e `row`, que as subclasses devem implementar.

A função `print_table` recebe uma lista de objetos, uma lista de nomes de colunas e um objeto formatador e imprime os dados em uma tabela formatada.

A função de fábrica `create_formatter` recebe um nome de formato e retorna o objeto formatador correspondente.

Concluída essa alteração, salve o arquivo e saia do editor.

### 2. Criar o formatador de texto

```bash
touch tableformat/formats/text.py
```

Adicione somente a classe `TextTableFormatter` a esse arquivo.

```python
# Text formatter implementation

__all__ = ['TextTableFormatter']

from ..formatter import TableFormatter

class TextTableFormatter(TableFormatter):
    '''
    Emit a table in plain-text format
    '''
    def headings(self, headers):
        print(' '.join('%10s' % h for h in headers))
        print(('-'*10 + ' ')*len(headers))

    def row(self, rowdata):
        print(' '.join('%10s' % d for d in rowdata))
```

A variável `__all__` especifica que apenas `TextTableFormatter` será exportada por `from module import *`.

A instrução `from ..formatter import TableFormatter` importa a classe `TableFormatter` do arquivo `formatter.py` no diretório pai.

A classe `TextTableFormatter` herda de `TableFormatter` e implementa `headings` e `row` para formatar dados como texto simples.

Depois de editar o formatador de texto, salve o arquivo e feche o editor.

### 3. Criar o formatador CSV

```bash
touch tableformat/formats/csv.py
```

Adicione somente a classe `CSVTableFormatter` a esse arquivo.

```python
# CSV formatter implementation

__all__ = ['CSVTableFormatter']

from ..formatter import TableFormatter

class CSVTableFormatter(TableFormatter):
    '''
    Output data in CSV format.
    '''
    def headings(self, headers):
        print(','.join(headers))

    def row(self, rowdata):
        print(','.join(str(d) for d in rowdata))
```

Como nas etapas anteriores, defina `__all__`, importe `TableFormatter` e implemente `headings` e `row` para formatar os dados em CSV.

Ao terminar o formatador CSV, salve o arquivo e saia do editor.

### 4. Criar o formatador HTML

```bash
touch tableformat/formats/html.py
```

Adicione somente a classe `HTMLTableFormatter` a esse arquivo.

```python
# HTML formatter implementation

__all__ = ['HTMLTableFormatter']

from ..formatter import TableFormatter

class HTMLTableFormatter(TableFormatter):
    '''
    Output data in HTML format.
    '''
    def headings(self, headers):
        print('<tr>', end='')
        for h in headers:
            print(f'<th>{h}</th>', end='')
        print('</tr>')

    def row(self, rowdata):
        print('<tr>', end='')
        for d in rowdata:
            print(f'<td>{d}</td>', end='')
        print('</tr>')
```

Mais uma vez, defina `__all__`, importe `TableFormatter` e implemente `headings` e `row` para formatar os dados em HTML.

Quando o formatador HTML estiver pronto, salve o arquivo e feche o editor.

## Etapa 5: Criar arquivos de inicialização do pacote

Em Python, os arquivos `__init__.py` marcam diretórios como pacotes. Crie um arquivo `__init__.py` nos diretórios `tableformat` e `formats`.

### 1. Criar o arquivo do pacote `tableformat`

```bash
touch tableformat/__init__.py
```

Adicione o conteúdo abaixo ao arquivo:

```python
# Re-export the original symbols from tableformat.py
from .formatter import create_formatter, print_table

__all__ = ['create_formatter', 'print_table']
```

Essas declarações disponibilizam as funções `create_formatter` e `print_table` no nível do pacote. As classes concretas permanecem em seus próprios módulos.

Após editar o inicializador, salve o arquivo e saia do editor.

### 2. Criar o arquivo do pacote `formats`

```bash
touch tableformat/formats/__init__.py
```

Você pode deixar esse arquivo vazio ou adicionar uma docstring simples:

```python
'''
Format implementations for different output formats.
'''
```

A docstring descreve brevemente a finalidade do pacote `formats`.

Por fim, salve o teste e feche o editor.

## Etapa 6: Testar a nova estrutura

Vamos criar um teste simples para confirmar que as alterações funcionam.

```bash
cd ~/project
touch test_tableformat.py
```

Adicione o conteúdo abaixo ao arquivo `test_tableformat.py`:

```python
# Test the tableformat package restructuring

from structly import *

# Create formatters of each type
text_fmt = create_formatter('text')
csv_fmt = create_formatter('csv')
html_fmt = create_formatter('html')

# Define some test data
class TestData:
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Create a list of test objects
data = [
    TestData('apple', 10),
    TestData('banana', 20),
    TestData('cherry', 30)
]

# Test text formatter
print("\nText Format:")
print_table(data, ['name', 'value'], text_fmt)

# Test CSV formatter
print("\nCSV Format:")
print_table(data, ['name', 'value'], csv_fmt)

# Test HTML formatter
print("\nHTML Format:")
print_table(data, ['name', 'value'], html_fmt)
```

Esse teste importa as funções e classes necessárias do pacote `structly`, cria um formatador de cada tipo, define dados de teste e testa cada formatador imprimindo os dados no formato correspondente.

Salve o arquivo e saia do editor. Em seguida, execute o teste:

```bash
python3 test_tableformat.py
```

Você deverá ver os mesmos dados formatados de três maneiras: texto, CSV e HTML. Se o resultado esperado aparecer, a reorganização do código foi concluída com sucesso.

Esses exemplos simples usam valores fixos. Para texto arbitrário, use um gravador CSV para tratar as aspas e escape os valores antes de renderizá-los em HTML.
