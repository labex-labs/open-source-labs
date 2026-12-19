# Mesclar uma ramificação e criar um commit de merge

Nesta etapa, você fará uma alteração em uma ramificação de funcionalidade e a mesclará em `master`. O repositório preparado contém um único commit.

## Criar a ramificação de funcionalidade

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

Procure `feature-branch` no novo commit. A ramificação `master` ainda aponta para o pai dele. Uma mesclagem normal poderia avançar `master` diretamente até a ponta da funcionalidade. Isso se chama avanço rápido.

## Criar um commit de merge

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

A opção `--no-ff` solicita um commit de merge mesmo quando um avanço rápido é possível. Procure dois IDs de pais em uma linha. O primeiro é a ponta anterior de `master`; o segundo é a ponta de `feature-branch`. A última linha do arquivo deve ser `New line`.

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

O primeiro diff mostra a linha adicionada. O segundo deve estar vazio, pois o arquivo mesclado corresponde à versão da funcionalidade.
