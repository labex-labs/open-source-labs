# Solution de l’étape 1

Pour relever ce défi, vous allez d’abord créer un commit qui se retrouvera « perdu », puis le retrouver avec `git fsck`. Voici la marche à suivre.

1.  Accédez au dépôt `git-playground` et configurez votre nom et votre adresse e-mail dans Git.

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  Créez la branche `one-branch` et basculez dessus.

    ```shell
    git checkout -b one-branch
    ```

3.  Dans cette nouvelle branche, supprimez `file2.txt` et enregistrez cette modification dans un commit. Git crée alors un nouvel objet de type commit.

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  Revenez sur la branche `master`.

    ```shell
    git checkout master
    ```

5.  Supprimez la branche `one-branch`. C’était la seule branche qui pointait vers le commit de suppression de `file2.txt`. Ce commit est donc « perdu », ou orphelin.

    ```shell
    git branch -D one-branch
    ```

6.  Exécutez `git fsck --lost-found`. Cette commande recherche les objets orphelins, comme le commit perdu, et en conserve une trace dans le répertoire `.git/lost-found`.

    ```shell
    git fsck --lost-found
    ```

7.  Enfin, affichez le contenu du répertoire `.git/lost-found` pour vérifier que Git a retrouvé le commit perdu. Le répertoire `commit` devrait apparaître.

    ```shell
    ls .git/lost-found
    ```
