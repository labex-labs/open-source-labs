# Effectuer un rebase interactif

Dans cette étape, vous regrouperez les deux commits les plus récents d’une branche privée. Effectuez cette réécriture uniquement dans le dépôt préparé.

## Examiner le point de départ

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

Vérifiez que les sujets des deux derniers commits sont `Added file2.txt` puis `Added file1.txt`. Arrêtez-vous si le statut indique des modifications. La branche `before-squash` conserve les commits d’origine.

## Préparer le rebase

La commande interactive `git rebase -i HEAD~2` affiche ces commits du plus ancien au plus récent. La première ligne doit conserver `pick`. Remplacez la deuxième action par `squash` pour la combiner avec le commit précédent. Git ouvre ensuite un éditeur de message.

La commande suivante effectue ces deux actions dans l’éditeur pour cet historique précis avec GNU `sed`. Exécutez-la une seule fois. Elle modifie la deuxième action et définit le sujet combiné.

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

Si Git s’arrête sur un conflit, examinez `git status`. Après avoir résolu le conflit et indexé les fichiers concernés, utilisez `git rebase --continue`. Pour abandonner un rebase en cours, utilisez `git rebase --abort`.

## Comparer le résultat

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

Vous devez obtenir deux commits au total : `Added file1.txt and file2.txt` au-dessus de `Start guide`. Les deux noms de fichiers doivent apparaître sous le nouveau sujet. La dernière commande ne doit afficher aucune différence. La réécriture change les identifiants de commit ; coordonnez-vous avec les autres contributeurs avant de réécrire une branche partagée.
