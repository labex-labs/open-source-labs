# Einen Fixup-Commit erstellen

In diesem Schritt fügst du `hello.txt` zu der Änderung hinzu, mit der `file1.txt` eingeführt wurde. Verwende dafür ausschließlich diesen privaten Übungsverlauf. Das Umschreiben veröffentlichter Commits kann die Arbeit anderer stören.

## Ziel-Commit finden

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

Das neueste Thema sollte `Added file2.txt` lauten, gefolgt von `Added file1.txt` und `Start guide`. Der Status sollte leer sein. Das Ziel ist derzeit `HEAD^`. Notiere seine ID, bevor du einen weiteren Commit erstellst.

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

Fahre im selben Terminal nur fort, wenn das Thema `Added file1.txt` lautet.

## Fixup erstellen

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

Das neueste Thema sollte `fixup! Added file1.txt` lauten. Der ursprüngliche Commit ist weiterhin unverändert. Der neue Commit gibt an, zu welchem Commit die Korrektur gehört.

## Korrektur in den Ziel-Commit übernehmen

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

Das Rebase beginnt nach dem Eltern-Commit des Ziels und bezieht daher den Ziel-Commit ein. Autosquash verschiebt den Fixup direkt neben diesen Commit. Der Sequenzeditor übernimmt den vorgeschlagenen Plan unverändert. Prüfe, ob `file1.txt` und `hello.txt` gemeinsam unter `Added file1.txt` aufgeführt sind. Der Branch-Tipp fügt weiterhin `file2.txt` hinzu. Der abschließende Diff sollte leer sein, weil die zusammengefassten Dateiinhalte gleich geblieben sind.
