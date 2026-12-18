# Verlorene Dateien finden

Bei der Arbeit an einem Projekt im Repository `git-playground` fällt Ihnen auf, dass einige Dateien fehlen. Sie wissen weder, wann sie gelöscht wurden, noch, wie Sie sie wiederherstellen können. Ihre Aufgabe ist es, mit Git verlorene Dateien und Commits im Repository zu finden.

1. Klonen Sie das Repository `git-playground`.

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. Wechseln Sie in das Verzeichnis des Repositorys und konfigurieren Sie den Namen und die E-Mail-Adresse für Ihre Git-Commits.

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. Erstellen Sie einen Branch namens `one-branch` und wechseln Sie zu diesem Branch. Löschen Sie `file2.txt` und erstellen Sie einen Commit mit der Nachricht "Remove file2".

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. Wechseln Sie zurück zum Branch `master` und löschen Sie den Branch `one-branch`.

```shell
git checkout master
git branch -D one-branch
```

5. Führen Sie `git fsck --lost-found` aus, um nach verlorenen Dateien und Commits zu suchen.

```shell
git fsck --lost-found
```

6. Sehen Sie im Verzeichnis `.git/lost-found` nach, ob Dateien wiederhergestellt wurden.

```shell
ls .git/lost-found
```

7. Falls Sie Dateien finden, prüfen Sie anhand des Inhalts, ob es sich um die vermissten Dateien handelt.

Der Befehl `ls .git/lost-found` liefert die folgende Ausgabe.

```shell
commit
```
