# Nicht verfolgte Änderungen verwerfen

In diesem Schritt entfernst du eine nicht verfolgte Datei, nachdem du genau geprüft hast, was Git löschen würde.

```bash
cd /home/labex/project/git-playground
git status --short
cat new-file.txt notes.txt
```

Die beiden Fragezeichen neben jedem Pfad bedeuten, dass die Datei nicht verfolgt wird. Die erste Datei enthält `temporary`. Behalte die zweite Datei, deren Inhalt `keep this` lautet.

## Bereinigung in der Vorschau anzeigen

```bash
git clean -n -- new-file.txt
```

Achte auf `Would remove new-file.txt`. Beende den Schritt, falls etwas anderes angezeigt wird. Die Option `-n` zeigt die Entfernung nur in einer Vorschau an. Sichere in eigenen Projekten zuerst alle wertvollen, nicht verfolgten Dateien. Git kann eine Datei nicht wiederherstellen, die es nie gespeichert hat.

## Nur die Übungsdatei entfernen

Führe den folgenden Befehl nur im vorbereiteten Verzeichnis und mit demselben Pfad aus, den du in der Vorschau geprüft hast.

```bash
git clean -f -- new-file.txt
git status --short
cat notes.txt
```

Die Option `-f` erlaubt das Löschen. Erwarte `?? notes.txt` und den Text `keep this`. Der Pfad nach `--` begrenzt den Vorgang. Eine Bereinigung ohne Pfadangabe könnte auch andere nicht verfolgte Dateien entfernen.
