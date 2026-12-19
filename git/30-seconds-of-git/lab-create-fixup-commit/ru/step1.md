# Создание коммита fixup

На этом шаге вы добавите `hello.txt` к изменению, которое добавило `file1.txt`. Работайте только с этой личной учебной историей. Переписывание опубликованных коммитов может помешать коллегам.

## Поиск целевого коммита

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

Последними темами должны быть `Added file2.txt`, затем `Added file1.txt` и `Start guide`. Вывод status должен быть пустым. Целевой коммит сейчас обозначен как `HEAD^`. Запишите его ID до создания нового коммита.

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

Продолжайте в этом же терминале, только если тема — `Added file1.txt`.

## Создание коммита fixup

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

Последней темой должна быть `fixup! Added file1.txt`. Исходный коммит не изменился. Новый коммит указывает, куда следует включить исправление.

## Объединение исправления с целевым коммитом

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

Rebase начинается после родителя целевого коммита, поэтому целевой коммит включён в операцию. Autosquash перемещает fixup рядом с ним. Редактор последовательности принимает предложенный план без изменений. Убедитесь, что `file1.txt` и `hello.txt` находятся вместе в коммите `Added file1.txt`. Вершина ветки по-прежнему добавляет `file2.txt`. Итоговый diff должен быть пустым, поскольку объединённое содержимое файлов не изменилось.
