# Redefinir a ramificação local master para corresponder ao remoto

Nesta etapa, você fará com que a `master` local corresponda a `origin/master`, mantendo uma referência separada para seu commit. Trabalhe somente neste repositório descartável.

## Conferir o destino

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Confirme que os dois endereços são `../remote.git` e que a ramificação é `master`. Pare se houver alterações nos arquivos. Uma ramificação de backup protege somente o trabalho commitado.

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

A ramificação local contém `Keep a local idea`. O lado remoto contém `Added file2.txt` e `Added file1.txt`. Agora, a ramificação `saved-local` preserva sua ponta local. Em um projeto compartilhado, considere fazer merge ou rebase se quiser combinar as duas linhas de trabalho.

## Corresponder ao snapshot obtido

Um hard reset descarta alterações preparadas e não preparadas em caminhos rastreados. Também pode remover arquivos não rastreados que estejam no caminho. Faça backup de qualquer trabalho valioso antes de usá-lo.

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

As duas contagens devem ser `0`. O status não deve listar arquivos alterados. A árvore de trabalho não contém mais `idea.txt`, mas o último comando ainda imprime `local idea` a partir do commit salvo. Não foi necessário fazer push.
