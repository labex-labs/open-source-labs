# Retrouver des fichiers perdus

En travaillant sur un projet dans le dépôt `git-playground`, vous constatez que certains fichiers manquent. Vous ignorez quand ils ont été supprimés et comment les récupérer. Votre tâche consiste à utiliser Git pour retrouver les fichiers et les commits perdus dans le dépôt.

1. Clonez le dépôt `git-playground`.

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. Accédez au répertoire du dépôt et configurez le nom et l’adresse e-mail à utiliser pour les commits Git.

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. Créez une branche nommée `one-branch` et basculez dessus. Supprimez `file2.txt` et créez un commit avec le message "Remove file2".

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. Revenez sur la branche `master` et supprimez la branche `one-branch`.

```shell
git checkout master
git branch -D one-branch
```

5. Exécutez `git fsck --lost-found` pour rechercher les fichiers et les commits perdus.

```shell
git fsck --lost-found
```

6. Examinez le répertoire `.git/lost-found` pour voir si des fichiers ont été récupérés.

```shell
ls .git/lost-found
```

7. Si vous trouvez des fichiers, examinez leur contenu pour vérifier qu’il s’agit bien de ceux qui manquaient.

La commande `ls .git/lost-found` donne le résultat suivant.

```shell
commit
```
