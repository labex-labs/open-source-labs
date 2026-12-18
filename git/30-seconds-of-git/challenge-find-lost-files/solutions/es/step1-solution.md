# Solución del paso 1

Para resolver este desafío, primero tienes que crear un commit que quede «perdido» y luego localizarlo con `git fsck`. Sigue estos pasos.

1.  Entra en el repositorio `git-playground` y configura tu nombre y correo electrónico en Git.

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  Crea la rama `one-branch` y cambia a ella.

    ```shell
    git checkout -b one-branch
    ```

3.  En la rama nueva, elimina `file2.txt` y registra el cambio con un commit. Así se crea un nuevo objeto de tipo commit.

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  Vuelve a la rama `master`.

    ```shell
    git checkout master
    ```

5.  Elimina la rama `one-branch`. Era la única rama que apuntaba al commit en el que eliminaste `file2.txt`. Ahora ese commit está «perdido» o colgante.

    ```shell
    git branch -D one-branch
    ```

6.  Ejecuta `git fsck --lost-found`. El comando busca objetos colgantes, como el commit perdido, y guarda los registros correspondientes en el directorio `.git/lost-found`.

    ```shell
    git fsck --lost-found
    ```

7.  Por último, muestra el contenido de `.git/lost-found` para comprobar que Git ha encontrado el commit perdido. Deberías ver el directorio `commit`.

    ```shell
    ls .git/lost-found
    ```
