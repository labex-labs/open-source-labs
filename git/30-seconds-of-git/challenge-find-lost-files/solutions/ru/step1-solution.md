# Решение для шага 1

Чтобы решить задачу, сначала создайте коммит, который затем «потеряется», а потом найдите его с помощью `git fsck`. Выполните следующие действия.

1.  Перейдите в репозиторий `git-playground` и настройте своё имя и адрес электронной почты в Git.

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  Создайте ветку `one-branch` и переключитесь на неё.

    ```shell
    git checkout -b one-branch
    ```

3.  В новой ветке удалите `file2.txt` и зафиксируйте изменение. Git создаст новый объект коммита.

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  Вернитесь в ветку `master`.

    ```shell
    git checkout master
    ```

5.  Удалите ветку `one-branch`. Только эта ветка указывала на коммит, в котором вы удалили `file2.txt`. Теперь коммит «потерян», или, в терминологии Git, стал висячим.

    ```shell
    git branch -D one-branch
    ```

6.  Выполните `git fsck --lost-found`. Команда найдёт висячие объекты, в том числе потерянный коммит, и создаст для них записи в каталоге `.git/lost-found`.

    ```shell
    git fsck --lost-found
    ```

7.  Наконец, выведите содержимое каталога `.git/lost-found`, чтобы убедиться, что Git нашёл потерянный коммит. В списке должен быть каталог `commit`.

    ```shell
    ls .git/lost-found
    ```
