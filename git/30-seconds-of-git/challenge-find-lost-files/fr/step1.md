# Retrouver des fichiers perdus

En travaillant sur un projet dans le dépôt `git-playground`, vous constatez que certains fichiers manquent. Vous ignorez quand ils ont été supprimés et comment les récupérer. Votre tâche consiste à utiliser Git pour retrouver les fichiers et les commits perdus dans le dépôt.

## Tâches

1. Accédez au répertoire du dépôt et configurez le nom et l’adresse e-mail à utiliser pour les commits Git.
2. Créez une branche nommée `one-branch` et basculez dessus. Supprimez `file2.txt` et créez un commit avec le message "Remove file2".
3. Revenez sur la branche `master` et supprimez la branche `one-branch`.
4. Recherchez les fichiers et les commits perdus.
5. Examinez le répertoire `.git/lost-found` pour voir si des fichiers ont été récupérés.
6. Si vous trouvez des fichiers, examinez leur contenu pour vérifier qu’il s’agit bien de ceux qui manquaient.

La commande `ls .git/lost-found` donne le résultat suivant.

```shell
commit
```
