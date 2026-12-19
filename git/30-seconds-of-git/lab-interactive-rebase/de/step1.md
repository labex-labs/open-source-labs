# Ein interaktives Rebase durchführen

In diesem Schritt fasst du die beiden neuesten Commits in einem privaten Branch zusammen. Nimm diese Umschreibung nur im vorbereiteten Repository vor.

## Ausgangspunkt prüfen

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

Prüfe, dass die beiden neuesten Themen `Added file2.txt` und `Added file1.txt` lauten, in dieser Reihenfolge. Beende den Schritt, wenn der Status Änderungen anzeigt. Der Branch `before-squash` bewahrt die ursprünglichen Commits.

## Rebase planen

Der interaktive Befehl `git rebase -i HEAD~2` listet diese Commits vom ältesten zum neuesten auf. Die erste Zeile soll `pick` behalten. Ändere die Aktion in der zweiten Zeile zu `squash`, damit dieser Commit mit dem vorhergehenden zusammengeführt wird. Anschließend öffnet Git einen Editor für die Commit-Nachricht.

Der folgende Befehl führt diese beiden Editor-Aktionen für genau diesen Verlauf mit GNU `sed` aus. Führe ihn einmal aus. Er ändert die zweite Aktion und setzt das zusammengeführte Thema.

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

Falls Git wegen eines Konflikts anhält, prüfe `git status`. Nachdem du die betroffenen Dateien korrigiert und vorgemerkt hast, fahre mit `git rebase --continue` fort. Mit `git rebase --abort` brichst du ein laufendes Rebase ab.

## Ergebnisse vergleichen

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

Erwarte nur zwei Commits: `Added file1.txt and file2.txt` oberhalb von `Start guide`. Unter dem neuen Thema sollten beide Dateinamen erscheinen. Der letzte Befehl sollte keine Unterschiede anzeigen. Beim Umschreiben ändern sich Commit-IDs; sprich dich daher mit anderen ab, bevor du gemeinsam genutzte Branches umschreibst.
