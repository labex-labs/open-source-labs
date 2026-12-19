# Fusionner une branche et créer un commit de fusion

Dans cette étape, vous apporterez une modification sur une branche de fonctionnalité, puis la fusionnerez dans `master`. Le dépôt préparé contient un seul commit.

## Créer la branche de fonctionnalité

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

Repérez `feature-branch` sur le nouveau commit. La branche `master` pointe toujours vers son parent. Une fusion normale pourrait simplement avancer `master` jusqu’au sommet de la branche de fonctionnalité : c’est une avance rapide.

## Créer un commit de fusion

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

L’option `--no-ff` demande un commit de fusion même si une avance rapide est possible. Repérez deux identifiants de parent sur une même ligne. Le premier est l’ancien sommet de `master`, le second le sommet de `feature-branch`. La dernière ligne du fichier doit être `New line`.

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

La première comparaison affiche la ligne ajoutée. La seconde doit être vide, car le fichier fusionné est identique à celui de la branche de fonctionnalité.
