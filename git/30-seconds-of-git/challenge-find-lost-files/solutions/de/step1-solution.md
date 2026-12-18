# Lösung zu Schritt 1

Zur Lösung dieser Aufgabe erzeugen Sie zunächst einen Commit, der „verloren“ geht. Anschließend finden Sie ihn mit `git fsck` wieder. Gehen Sie dazu wie folgt vor.

1.  Wechseln Sie in das Repository `git-playground` und konfigurieren Sie Ihren Namen und Ihre E-Mail-Adresse für Git.

    ```shell
    cd /home/labex/project/git-playground
    git config --global user.name "labex"
    git config --global user.email "labex@labex.io"
    ```

2.  Erstellen Sie den Branch `one-branch` und wechseln Sie zu ihm.

    ```shell
    git checkout -b one-branch
    ```

3.  Löschen Sie im neuen Branch die Datei `file2.txt` und halten Sie die Änderung in einem Commit fest. Dabei entsteht ein neues Commit-Objekt.

    ```shell
    git rm file2.txt
    git commit -m "Remove file2"
    ```

4.  Wechseln Sie zurück zum Branch `master`.

    ```shell
    git checkout master
    ```

5.  Löschen Sie den Branch `one-branch`. Er war der einzige Branch, der auf den Commit zeigte, in dem Sie `file2.txt` gelöscht haben. Der Commit ist jetzt „verloren“ oder verwaist.

    ```shell
    git branch -D one-branch
    ```

6.  Führen Sie `git fsck --lost-found` aus. Der Befehl sucht nach verwaisten Objekten wie dem verlorenen Commit und legt dafür Einträge in `.git/lost-found` an.

    ```shell
    git fsck --lost-found
    ```

7.  Listen Sie abschließend den Inhalt des Verzeichnisses `.git/lost-found` auf, um zu prüfen, ob Git den verlorenen Commit gefunden hat. Sie sollten das Verzeichnis `commit` sehen.

    ```shell
    ls .git/lost-found
    ```
