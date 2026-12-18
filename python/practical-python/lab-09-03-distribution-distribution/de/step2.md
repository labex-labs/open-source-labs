# MANIFEST.in erstellen

In diesem Schritt nimmst du zwei CSV-Dateien in das Quellarchiv auf. Erstelle `MANIFEST.in` neben `setup.py` in `~/project/porty-app` und speichere diese Zeile darin.

```text
include *.csv
```

Dieses Muster nimmt die CSV-Dateien im Projektstammverzeichnis in die Quelldistribution auf. Es installiert sie nicht als importierbare Python-Module.
