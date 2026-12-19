# Visualizar o status atual

Nesta etapa, você lerá a ramificação atual e os estados dos arquivos e verá como preparar alterações muda o relatório.

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

Encontre `master` na saída longa. O formato curto deve mostrar um espaço e `M` antes de `README.md`, além de dois pontos de interrogação antes de `notes.txt`. A primeira coluna descreve o índice em relação ao commit atual. A segunda descreve a árvore de trabalho em relação ao índice. O par `??` marca um caminho novo não rastreado.

## Compare as duas colunas

Prepare somente o arquivo rastreado e, em seguida, adicione outra linha à cópia de trabalho.

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

Procure `MM README.md`. O diff preparado mostra `hello,labex`. O diff não preparado mostra `local draft`. O arquivo não rastreado não aparece em nenhum dos dois diffs.

## Salve o status atual

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

O arquivo fica fora do repositório, então não aparece no próprio relatório. Mantenha as alterações e compare as duas linhas.

```text
MM README.md
?? notes.txt
```
