# Verlorene Dateien finden

Bei der Arbeit an einem Projekt im Repository `git-playground` fällt Ihnen auf, dass einige Dateien fehlen. Sie wissen weder, wann sie gelöscht wurden, noch, wie Sie sie wiederherstellen können. Ihre Aufgabe ist es, mit Git verlorene Dateien und Commits im Repository zu finden.

## Aufgaben

1. Wechseln Sie in das Verzeichnis des Repositorys und konfigurieren Sie den Namen und die E-Mail-Adresse für Ihre Git-Commits.
2. Erstellen Sie einen Branch namens `one-branch` und wechseln Sie zu diesem Branch. Löschen Sie `file2.txt` und erstellen Sie einen Commit mit der Nachricht "Remove file2".
3. Wechseln Sie zurück zum Branch `master` und löschen Sie den Branch `one-branch`.
4. Suchen Sie nach verlorenen Dateien und Commits.
5. Sehen Sie im Verzeichnis `.git/lost-found` nach, ob Dateien wiederhergestellt wurden.
6. Falls Sie Dateien finden, prüfen Sie anhand des Inhalts, ob es sich um die vermissten Dateien handelt.

Der Befehl `ls .git/lost-found` liefert die folgende Ausgabe.

```shell
commit
```
