# Commits nach Autor anzeigen

In diesem Schritt findest du beide Commits von Hang und speicherst ihre Betreffzeilen außerhalb des Repositorys.

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

Die Felder stehen für Autor, Committer und Betreff. Suche die beiden Zeilen, in denen `Hang` die Änderung verfasst hat, sie aber von `Practice Author` aufgezeichnet wurde. Beim Initial-Commit ist eine andere Person als Autor eingetragen.

## Nach Autor filtern

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

Erwarte bei der ersten Abfrage zwei Zeilen und bei der zweiten keine. Der Autorenfilter sucht nach einem Muster in der Autorenidentität. Ein häufiger Name kann auf mehrere Personen zutreffen; verwende bei Bedarf ein genaueres Muster.

## Bericht speichern

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

Die eckigen Klammern um den Punkt machen ihn im Muster zu einem wörtlichen Punkt. Die spitzen Klammern begrenzen die Übereinstimmung auf die E-Mail-Adresse. Prüfe, dass der neueste Betreff zuerst erscheint.

```text
Added file2.txt
Added file1.txt
```
