# Слияние ветки с созданием коммита слияния

На этом шаге вы внесёте одно изменение в ветку функции и объедините её с `master`. В подготовленном репозитории есть один коммит.

## Создание ветки функции

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

Найдите `feature-branch` на новом коммите. Ветка `master` по-прежнему указывает на его родителя. Обычное слияние могло бы просто переместить `master` на вершину ветки функции. Это называется перемоткой вперёд.

## Создание коммита слияния

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

Параметр `--no-ff` запрашивает коммит слияния, даже если возможна перемотка вперёд. Найдите два ID родителей в одной строке. Первый — прежняя вершина `master`, второй — вершина `feature-branch`. Последней строкой файла должна быть `New line`.

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

В первом diff показана добавленная строка. Второй diff должен быть пустым, поскольку объединённый файл совпадает с версией ветки функции.
