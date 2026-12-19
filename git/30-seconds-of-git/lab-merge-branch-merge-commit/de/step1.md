# Einen Branch zusammenführen und einen Merge-Commit erstellen

In diesem Schritt nimmst du eine Änderung in einem Feature-Branch vor und führst ihn mit `master` zusammen. Das vorbereitete Repository enthält einen einzelnen Commit.

## Feature-Branch erstellen

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

Suche den neuen Commit mit `feature-branch`. Der Branch `master` zeigt weiterhin auf dessen Eltern-Commit. Eine normale Zusammenführung könnte `master` direkt auf den Stand des Feature-Branches vorsetzen. Das nennt man Fast-Forward.

## Merge-Commit erstellen

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

Die Option `--no-ff` fordert auch dann einen Merge-Commit an, wenn ein Fast-Forward möglich wäre. Suche nach zwei Eltern-IDs in einer Zeile. Die erste ist der vorherige Stand von `master`, die zweite der Stand von `feature-branch`. Die letzte Zeile der Datei sollte `New line` lauten.

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

Der erste Diff zeigt die hinzugefügte Zeile. Der zweite sollte leer sein, weil die zusammengeführte Datei mit der Version des Feature-Branches übereinstimmt.
