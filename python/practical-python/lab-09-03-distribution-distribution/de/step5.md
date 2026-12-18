# Kommentar

In diesem Schritt prüfst du die installierte Kopie außerhalb des Quellbaums. Andernfalls könnte Python zuerst den lokalen Ordner finden.

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

Suche nach einem Pfad unter `porty-env`, der mit `porty/stock.py` endet. Dieses Beispiel verwendet reines Python. Zusätzliche Abhängigkeiten und kompilierte Erweiterungen können weitere Build-Werkzeuge erfordern.
