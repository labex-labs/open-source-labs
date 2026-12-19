# Aktuellen Status anzeigen

In diesem Schritt liest du den aktuellen Branch und die Dateizustände aus. Anschließend siehst du, wie das Vormerken einer Änderung die Statusausgabe verändert.

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

Suche in der ausführlichen Ausgabe nach `master`. Die Kurzform sollte vor `README.md` ein Leerzeichen und `M` sowie vor `notes.txt` zwei Fragezeichen anzeigen. Die erste Spalte beschreibt den Index im Vergleich zum aktuellen Commit. Die zweite zeigt den Arbeitsbaum im Vergleich zum Index. Das Paar `??` kennzeichnet einen neuen, nicht verfolgten Pfad.

## Die beiden Spalten vergleichen

Nimm nur die verfolgte Datei in den Index auf und füge anschließend im Arbeitsverzeichnis eine weitere Zeile hinzu.

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

Suche nach `MM README.md`. Der zwischengespeicherte Diff zeigt `hello,labex`. Der nicht vorgemerkte Diff zeigt `local draft`. Die nicht verfolgte Datei erscheint in keinem der beiden Diffs.

## Aktuellen Status speichern

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

Die Datei liegt außerhalb des Repositorys und erscheint deshalb nicht in ihrem eigenen Bericht. Lass die Änderungen bestehen und vergleiche die beiden Zeilen.

```text
MM README.md
?? notes.txt
```
