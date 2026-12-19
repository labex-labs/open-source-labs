# Lokalen master-Branch an den Remote-Stand anpassen

In diesem Schritt bringst du deinen lokalen `master`-Branch auf denselben Stand wie `origin/master` und behältst zugleich einen separaten Verweis auf deinen eigenen Commit. Arbeite ausschließlich in diesem entbehrlichen Übungsrepository.

## Zielzustand prüfen

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Bestätige, dass beide Adressen `../remote.git` lauten und der Branch `master` ist. Beende den Schritt, wenn Dateien geändert wurden. Ein Sicherungs-Branch schützt nur committete Arbeit.

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

Der lokale Branch enthält `Keep a local idea`. Auf der Remote-Seite befinden sich `Added file2.txt` und `Added file1.txt`. Der Branch `saved-local` bewahrt jetzt deinen lokalen Branch-Tipp. In einem gemeinsamen Projekt kannst du die Änderungen zusammenführen oder rebasen, wenn du beide Arbeitsstände erhalten möchtest.

## An den abgerufenen Stand anpassen

Ein Hard-Reset verwirft vorgemerkte und nicht vorgemerkte Änderungen an verfolgten Pfaden. Er kann außerdem nicht verfolgte Dateien entfernen, die im Weg liegen. Sichere wertvolle Arbeit, bevor du ihn verwendest.

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

Beide Zähler sollten `0` anzeigen. Der Status sollte keine geänderten Dateien auflisten. `idea.txt` befindet sich nicht mehr im Arbeitsverzeichnis, aber der letzte Befehl gibt `local idea` aus dem gesicherten Commit weiterhin aus. Ein Push war nicht nötig.
