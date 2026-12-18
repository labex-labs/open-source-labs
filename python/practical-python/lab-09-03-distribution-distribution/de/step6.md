# Übung 9.5: Ein Paket erstellen

In diesem Schritt überprüfst du dein Paket so, als würdest du es einer Kollegin oder einem Kollegen übergeben. Vergleiche die Struktur von `porty-app/` mit den vorherigen Schritten. Wo sollten `setup.py` und `MANIFEST.in` relativ zu `porty/` liegen?

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

Erwarte die Version `0.0.1`. Finde das Archiv, das du weitergeben kannst, im Verzeichnis `dist/`. Es können auch Build-Ausgaben wie `porty.egg-info` vorhanden sein.
