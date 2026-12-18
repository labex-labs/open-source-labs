# Exportando Tudo do Pacote

Nesta etapa, você especificará quais nomes uma importação com curinga de `structly` disponibiliza.

Em Python, organizar pacotes é essencial para gerenciar o código com eficiência. Agora vamos avançar mais um passo e definir quais símbolos serão exportados no nível do pacote. Exportar símbolos significa disponibilizar determinadas funções, classes ou variáveis para outras partes do código ou para quem usar o pacote.

## Adicionando `__all__` ao pacote

Ao trabalhar com pacotes Python, você pode controlar quais símbolos ficam acessíveis quando alguém usa `from structly import *`. A lista `__all__` permite controlar exatamente o que essa instrução disponibiliza. Ao declarar a lista no `__init__.py`, você define o que será exposto por `from structly import *`. Sem `__all__`, `import *` pode incluir nomes inesperados. A lista `__all__` controla o padrão `import *`, mas `import *` deve ser usado com critério.

Primeiro, crie ou atualize o arquivo `__init__.py`. O comando `touch` cria o arquivo caso ele ainda não exista.

```bash
touch ~/project/structly/__init__.py
```

Agora abra `__init__.py` e adicione uma lista `__all__` com todos os símbolos que queremos exportar. Agrupe os nomes conforme o módulo de origem, como `structure`, `reader` e `tableformat`.

```python
# structly/__init__.py

from .structure import *
from .reader import *
from .tableformat import *

# Define what symbols are exported when using "from structly import *"
__all__ = ['Structure',  # from structure
           'read_csv_as_instances', 'read_csv_as_dicts',  # from reader
           'create_formatter', 'print_table']  # from tableformat
```

Depois de adicionar o código, salve o arquivo e saia do editor.

## Entendendo `import *`

O padrão `from module import *` geralmente não é recomendado em código Python. Há vários motivos:

- Ele pode poluir o namespace com símbolos inesperados e causar conflitos de nomes.
- Fica difícil identificar de qual módulo cada símbolo veio, o que complica a leitura e a manutenção.
- Pode haver sombreamento (shadowing), quando uma variável ou função local tem o mesmo nome de outra variável ou função de um módulo, causando comportamento inesperado.

Ainda assim, há casos específicos em que `import *` é apropriado:

- Em pacotes concebidos para serem usados como uma unidade coesa, pois facilita o acesso aos símbolos necessários.
- Quando o pacote define uma interface clara por meio de `__all__`, que controla os símbolos exportados.
- Em uso interativo, como em um REPL (Read-Eval-Print Loop) Python, no qual importar tudo de uma vez pode ser conveniente.

## Testando com Import \*

Para confirmar que podemos importar todos os símbolos de uma vez, vamos criar outro arquivo de teste com o comando `touch`.

```bash
touch ~/project/test_import_all.py
```

Agora abra `test_import_all.py` e adicione o conteúdo abaixo. O código importa todos os símbolos do pacote `structly` e verifica se alguns dos símbolos importantes estão disponíveis.

```python
# Test importing everything at once

from structly import *

# Try using the imported symbols
print(f"Structure symbol is available: {Structure is not None}")
print(f"read_csv_as_instances symbol is available: {read_csv_as_instances is not None}")
print(f"create_formatter symbol is available: {create_formatter is not None}")
print(f"print_table symbol is available: {print_table is not None}")

print("All symbols successfully imported!")
```

Salve o arquivo e saia do editor. Para executar o teste, primeiro acesse o diretório do projeto com `cd` e depois execute o script Python.

```bash
cd ~/project
python3 test_import_all.py
```

Se tudo estiver configurado corretamente, você verá uma confirmação de que todos os símbolos foram importados com sucesso.
