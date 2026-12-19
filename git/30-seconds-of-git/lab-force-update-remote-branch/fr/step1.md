# Mettre à jour une branche distante après la réécriture de l’historique

Dans cette étape, vous remplacerez le dernier commit sur un distant de pratique isolé. Utilisez cette procédure uniquement sur une branche privée dont la réécriture a été convenue. Pour un historique partagé, préférez ajouter un commit correctif.

## Identifier la pointe distante attendue

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Vérifiez que le distant est `../remote.git`, que la branche courante est `master` et qu’aucune modification de fichier n’est listée. Arrêtez-vous si quelque chose diffère. Cet exercice n’utilise aucun compte d’hébergement.

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

Vérifiez que le sujet le plus récent est `Added file2.txt`. Gardez ce terminal ouvert. La variable `expected` contient l’identifiant exact que vous avez vérifié.

## Réécrire le sujet

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

Chaque côté doit afficher un commit différent, sans différence de fichiers. Un push normal refuserait cette mise à jour qui n’est pas une avance rapide.

## Pousser avec un bail

Le bail exige que la branche distante soit toujours à l’identifiant examiné. S’il échoue, arrêtez-vous et examinez les autres changements. Ne remplacez pas la valeur attendue et ne forcez pas le push pour contourner un refus.

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

Le distant doit afficher `Update file2.txt` et la sauvegarde `Added file2.txt`. Le bail détecte une pointe modifiée ; il ne détermine pas si la réécriture convient aux autres contributeurs.
