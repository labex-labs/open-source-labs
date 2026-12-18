# Compreendendo a Complexidade da Importação de Pacotes

Nesta etapa, você vai inspecionar o pacote `structly` fornecido no WebIDE. Ao começar a trabalhar com pacotes Python, você logo percebe que importar módulos pode ficar complicado e verboso. Isso pode dificultar a leitura e a escrita do código. Neste laboratório, vamos examinar esse problema de perto e aprender a simplificar as importações.

## Estrutura Atual de Importação

Primeiro, abra o terminal. Ele é uma ferramenta para interagir com o sistema operacional do computador. Em seguida, acesse o diretório do projeto, onde ficam os arquivos relacionados a este projeto Python. Para isso, use o comando `cd`, abreviação de “change directory” (mudar de diretório).

```bash
cd ~/project
```

Agora que estamos no diretório do projeto, vamos examinar a estrutura atual do pacote `structly`. Em Python, um pacote organiza módulos relacionados. Use `ls -la` para listar todos os arquivos e diretórios do pacote `structly`, inclusive os ocultos.

```bash
ls -la structly
```

Você verá vários módulos Python dentro do pacote `structly`. Eles contêm funções e classes que podemos usar no código. No entanto, para acessar essa funcionalidade, atualmente precisamos escrever instruções de importação longas. Por exemplo:

```python
from structly.structure import Structure
from structly.reader import read_csv_as_instances
from structly.tableformat import create_formatter, print_table
```

Esses caminhos longos podem ser trabalhosos, especialmente quando precisam ser usados várias vezes. Também deixam o código menos legível, dificultando sua compreensão e depuração. Neste laboratório, vamos organizar o pacote para simplificar essas importações.

Vamos examinar o arquivo `__init__.py` do pacote. Esse arquivo especial é executado quando o pacote é importado e pode inicializá-lo e configurar as importações necessárias.

```bash
cat structly/__init__.py
```

O arquivo `__init__.py` também define o que a importação do pacote disponibiliza. O arquivo `__init__.py` provavelmente está vazio ou contém pouco código. Nas próximas etapas, vamos modificá-lo para simplificar as instruções de importação.

## Objetivo

Ao final deste laboratório, queremos usar instruções de importação bem mais simples. Em vez dos caminhos longos vistos anteriormente, poderemos escrever, por exemplo:

```python
from structly import Structure, read_csv_as_instances, create_formatter, print_table
```

Ou até mesmo:

```python
from structly import *
```

Essas importações simplificam o código e facilitam seu uso, sua escrita e sua manutenção.
