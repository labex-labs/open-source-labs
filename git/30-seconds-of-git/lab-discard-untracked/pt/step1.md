# Descartar alterações não rastreadas

Nesta etapa, você removerá um arquivo não rastreado depois de conferir exatamente o que o Git planeja excluir.

```bash
cd /home/labex/project/git-playground
git status --short
cat new-file.txt notes.txt
```

Os dois pontos de interrogação ao lado de cada caminho indicam que o arquivo não é rastreado. O primeiro contém `temporary`. Mantenha o segundo arquivo, que contém `keep this`.

## Pré-visualizar a limpeza

```bash
git clean -n -- new-file.txt
```

Procure `Would remove new-file.txt`. Pare se aparecer qualquer outra coisa. A opção `-n` apenas pré-visualiza a remoção. Em seus próprios projetos, faça backup de qualquer trabalho não rastreado importante. O Git não consegue restaurar um arquivo que nunca salvou.

## Remover somente o arquivo de prática

Execute o comando a seguir somente no diretório preparado e com o mesmo caminho que você pré-visualizou.

```bash
git clean -f -- new-file.txt
git status --short
cat notes.txt
```

A opção `-f` permite a exclusão. Espere `?? notes.txt` e o texto `keep this`. O caminho depois de `--` limitou a operação. Uma limpeza sem restrições também poderia remover outros arquivos não rastreados.
