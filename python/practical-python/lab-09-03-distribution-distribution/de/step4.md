# Deinen Code installieren

In diesem Schritt installierst du das Archiv in einer eigenen virtuellen Umgebung. Das Lab-Image enthält bereits `pip` und die Build-Werkzeuge. Mit `--without-pip` überspringst du die Einrichtung von pip; `--system-site-packages` macht die installierten Werkzeuge sichtbar. Diese Umgebung kann auf Systempakete zugreifen.

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

Die Installation verwendet das lokale Archiv und die vorhandenen Build-Werkzeuge. Prüfe, ob `porty-0.0.1` erfolgreich installiert wurde. Fehlt das Archiv, kehre zum Build-Schritt zurück.
