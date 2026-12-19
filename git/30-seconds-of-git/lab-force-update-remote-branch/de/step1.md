# Remote-Branch nach dem Umschreiben der Historie aktualisieren

In diesem Schritt ersetzt du den letzten Commit auf einem isolierten Übungs-Remote. Verwende dieses Verfahren nur für einen privaten Branch, dessen Umschreiben vereinbart wurde. Bei gemeinsam genutztem Verlauf solltest du stattdessen einen zusätzlichen Korrektur-Commit bevorzugen.

## Erwarteten Remote-Stand feststellen

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Prüfe, dass das Remote `../remote.git` lautet, der aktuelle Branch `master` ist und keine Dateiänderungen aufgeführt sind. Beende den Schritt, falls etwas davon abweicht. Für diese Übung wird kein Hosting-Konto verwendet.

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

Bestätige, dass das neueste Thema `Added file2.txt` lautet. Lass dieses Terminal geöffnet. Die Variable `expected` enthält genau den Commit, den du geprüft hast.

## Thema umschreiben

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

Auf jeder Seite sollte ein anderer Commit stehen, und es sollten keine Dateiunterschiede vorhanden sein. Ein normaler Push würde diese Aktualisierung zurückweisen, weil sie kein Fast-Forward ist.

## Mit einer Lease pushen

Die Lease verlangt, dass der Remote-Branch weiterhin auf die geprüfte ID zeigt. Schlägt sie fehl, halte an und untersuche die Änderungen. Ersetze den erwarteten Wert nicht und erzwinge den Push nicht bloß, um die Zurückweisung zu umgehen.

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

Erwarte auf dem Remote `Update file2.txt` und auf der Sicherung `Added file2.txt`. Eine Lease prüft, ob sich der Remote-Stand geändert hat. Sie entscheidet nicht, ob das Umschreiben für andere Beteiligte angemessen ist.
