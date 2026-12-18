# Criando MANIFEST.in

Nesta etapa, você incluirá dois arquivos CSV no arquivo de distribuição de código-fonte. Crie `MANIFEST.in` ao lado de `setup.py` em `~/project/porty-app` e salve esta linha:

```text
include *.csv
```

Este padrão inclui os arquivos CSV que estão na raiz do projeto na distribuição de código-fonte. Ele não os instala como módulos Python importáveis.
