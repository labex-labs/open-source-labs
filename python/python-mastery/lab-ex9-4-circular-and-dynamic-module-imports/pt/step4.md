# Usando Importações Dinâmicas

Nesta etapa, você vai carregar um módulo de formatador somente quando ele for solicitado. Remova as três importações abaixo de `TableFormatter` em `structly/tableformat/formatter.py`. Mantenha o registro e os mixins. Salve e teste antes de alterar a fábrica.

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

O resultado esperado é `RuntimeError: Unknown format text`. O registro está vazio porque nenhuma subclasse de formatador foi criada ainda. Substitua `create_formatter` por esta função.

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    if name not in ('text', 'csv', 'html'):
        raise ValueError('Unknown format %s' % name)
    if name not in TableFormatter._formats:
        __import__(f'{__package__}.formats.{name}')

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

A primeira verificação limita os nomes de módulo permitidos. Se um nome compatível ainda não estiver no registro, `__import__` carrega o módulo correspondente, e a definição da classe provoca o registro. Salve e confira as chaves em um processo novo.

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

O resultado esperado é `[]` antes da chamada, a linha com os dados das ações da IBM e, depois, `['text']`. Se a primeira lista já contiver nomes, verifique se restaram importações. Execute o comando em um processo novo, pois limpar o registro não recarrega os módulos armazenados em cache em `sys.modules`.
