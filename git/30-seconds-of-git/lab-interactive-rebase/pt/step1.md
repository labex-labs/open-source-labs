# Fazer um rebase interativo

Nesta etapa, você combinará os dois commits mais recentes em uma ramificação privada. Faça essa reescrita somente no repositório preparado.

## Revisar o ponto de partida

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

Confira se os dois assuntos mais recentes são `Added file2.txt` e `Added file1.txt`, nessa ordem. Pare se o status mostrar alterações. A ramificação `before-squash` preserva os commits originais.

## Planejar o rebase

O comando interativo `git rebase -i HEAD~2` lista esses commits do mais antigo para o mais recente. A primeira linha deve manter `pick`. Altere a segunda ação para `squash` para combiná-la com o commit anterior. Em seguida, o Git abre um editor de mensagem.

O comando a seguir executa essas duas ações do editor para este histórico específico usando GNU `sed`. Execute-o uma vez. Ele altera a segunda ação e fornece o assunto combinado.

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

Se o Git parar por causa de um conflito, inspecione `git status`. Depois de resolver e preparar os arquivos afetados, use `git rebase --continue`. Para abandonar um rebase em andamento, use `git rebase --abort`.

## Comparar os resultados

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

Espere dois commits, com `Added file1.txt and file2.txt` acima de `Start guide`. Os dois nomes de arquivo devem aparecer sob o novo assunto. O último comando não deve mostrar diferenças. A reescrita altera os IDs dos commits; combine com os colaboradores antes de reescrever ramificações compartilhadas.
