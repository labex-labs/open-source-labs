# Solução da etapa 1

Para resolver o desafio, primeiro crie um commit que ficará “perdido” e depois use `git fsck` para encontrá-lo. Siga estas etapas.

1.  Entre no repositório `git-playground` e configure seu nome e e-mail no Git.

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  Crie a branch `one-branch` e mude para ela.

    ```shell
    git checkout -b one-branch
    ```

3.  Na nova branch, exclua `file2.txt` e faça um commit dessa alteração. Isso cria um novo objeto de commit.

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  Volte para a branch `master`.

    ```shell
    git checkout master
    ```

5.  Exclua a branch `one-branch`. Ela era a única que apontava para o commit que excluiu `file2.txt`. Agora esse commit está “perdido”, ou seja, é um objeto pendente.

    ```shell
    git branch -D one-branch
    ```

6.  Execute `git fsck --lost-found`. O comando procura objetos pendentes, como o commit perdido, e grava os registros correspondentes no diretório `.git/lost-found`.

    ```shell
    git fsck --lost-found
    ```

7.  Por fim, liste o conteúdo de `.git/lost-found` para confirmar que o commit perdido foi encontrado. Você deve ver o diretório `commit`.

    ```shell
    ls .git/lost-found
    ```
