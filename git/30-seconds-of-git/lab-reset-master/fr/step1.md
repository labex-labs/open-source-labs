# Réinitialiser la branche locale master pour qu’elle corresponde à la branche distante

Dans cette étape, vous ferez correspondre votre `master` local à `origin/master` tout en conservant une référence distincte vers votre commit. Travaillez uniquement dans ce dépôt jetable.

## Vérifier la cible

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Vérifiez que les deux adresses sont `../remote.git` et que la branche courante est `master`. Arrêtez-vous si des fichiers ont été modifiés. Une branche de sauvegarde protège uniquement les commits.

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

La branche locale contient `Keep a local idea`. Le distant contient `Added file2.txt` et `Added file1.txt`. La branche `saved-local` conserve désormais votre sommet local. Dans un projet partagé, envisagez une fusion ou un rebase si vous voulez réunir les deux lignes de travail.

## Correspondre à l’instantané récupéré

Une réinitialisation stricte supprime les changements indexés et non indexés des chemins suivis. Elle peut aussi supprimer les fichiers non suivis qui gênent. Sauvegardez tout travail important avant de l’utiliser.

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

Les deux compteurs doivent être `0`. Le statut ne doit indiquer aucun fichier modifié. `idea.txt` ne figure plus dans l’arbre de travail, mais la dernière commande affiche encore `local idea` depuis le commit sauvegardé. Aucun push n’était nécessaire.
