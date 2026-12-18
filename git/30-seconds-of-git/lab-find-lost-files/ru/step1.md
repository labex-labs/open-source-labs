# Найти потерянные файлы

Во время работы над проектом в репозитории `git-playground` вы заметили, что некоторые файлы пропали. Вы не знаете, когда их удалили и как их восстановить. Ваша задача — найти потерянные файлы и коммиты в репозитории с помощью Git.

1. Клонируйте репозиторий `git-playground`.

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. Перейдите в каталог репозитория и настройте имя и адрес электронной почты автора коммитов в Git.

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. Создайте ветку `one-branch` и переключитесь на неё. Удалите `file2.txt` и создайте коммит с сообщением "Remove file2".

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. Вернитесь в ветку `master` и удалите ветку `one-branch`.

```shell
git checkout master
git branch -D one-branch
```

5. Выполните `git fsck --lost-found`, чтобы найти потерянные файлы и коммиты.

```shell
git fsck --lost-found
```

6. Проверьте каталог `.git/lost-found`, чтобы узнать, удалось ли восстановить какие-либо файлы.

```shell
ls .git/lost-found
```

7. Если файлы нашлись, изучите их содержимое и определите, те ли это файлы, которые пропали.

Команда `ls .git/lost-found` выведет следующий результат.

```shell
commit
```
