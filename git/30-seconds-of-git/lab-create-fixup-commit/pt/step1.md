# Criar um commit fixup

Nesta etapa, você incluirá `hello.txt` na alteração que introduziu `file1.txt`. Use somente este histórico privado de prática. Reescrever commits publicados pode prejudicar os colaboradores.

## Localizar o destino

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

O assunto mais recente deve ser `Added file2.txt`, seguido de `Added file1.txt` e `Start guide`. O status deve estar vazio. O destino é atualmente `HEAD^`. Registre seu ID antes de criar outro commit.

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

Continue no mesmo terminal somente se o assunto for `Added file1.txt`.

## Criar o fixup

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

O assunto mais recente deve ser `fixup! Added file1.txt`. O commit original permanece inalterado. O novo commit indica onde a correção deve ser incorporada.

## Incorporar a correção ao commit de destino

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

O rebase começa depois do pai do destino e, por isso, inclui o próprio destino. O autosquash move o fixup para junto dele. O editor da sequência aceita o plano proposto sem alterações. Procure `file1.txt` e `hello.txt` juntos sob `Added file1.txt`. A ponta ainda adiciona `file2.txt`. O diff final deve estar vazio, pois o conteúdo combinado dos arquivos permaneceu igual.
