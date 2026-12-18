# Eine Quelldistribution erstellen

In diesem Schritt erstellst du mit dem Python-3-Interpreter des Labs das Quellarchiv und untersuchst dessen Inhalt.

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

Suche unter dem Präfix `porty-0.0.1` nach `portfolio.csv`, `prices.csv`, `setup.py` und `porty/stock.py`. Fehlt eine CSV-Datei, überprüfe ihren Speicherort und die Schreibweise in `MANIFEST.in`, und erstelle das Archiv anschließend erneut.
