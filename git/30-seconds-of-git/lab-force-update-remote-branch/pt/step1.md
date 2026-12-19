# Atualizar a ramificação remota após reescrever o histórico

Nesta etapa, você substituirá o último commit em um remoto isolado de prática. Use este procedimento somente em uma ramificação privada cuja reescrita foi acordada. Para histórico compartilhado, prefira um commit corretivo adicional.

## Identificar a ponta remota esperada

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Confira se o remoto é `../remote.git`, se a ramificação atual é `master` e se não há alterações nos arquivos. Pare se algo for diferente. Este exercício não usa uma conta de hospedagem.

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

Confirme que o assunto mais recente é `Added file2.txt`. Mantenha este terminal aberto. A variável `expected` contém o ID exato que você revisou.

## Reescrever o assunto

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

Deve haver um commit diferente em cada lado e nenhuma diferença nos arquivos. Um push normal rejeitaria essa atualização que não é de avanço rápido.

## Fazer push com uma lease

A lease exige que a ramificação remota continue no ID revisado. Se ela falhar, pare e inspecione as outras alterações. Não substitua o valor esperado nem force o push apenas para contornar uma rejeição.

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

Espere `Update file2.txt` no remoto e `Added file2.txt` no backup. A lease verifica se a ponta mudou. Ela não decide se a reescrita é apropriada para os colaboradores.
