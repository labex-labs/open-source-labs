# Creating a source distribution

In this step, you will build the source archive using the lab's Python 3 interpreter and inspect the files it contains.

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

Look for `portfolio.csv`, `prices.csv`, `setup.py` and `porty/stock.py` under the `porty-0.0.1` prefix. If a CSV file is missing, check its location and the spelling of `MANIFEST.in`, then rebuild.
