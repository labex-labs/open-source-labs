# Commentary

In this step, you will check the installed copy from outside the source tree. Otherwise, Python might find the local folder first.

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

Look for a path under `porty-env` ending in `porty/stock.py`. This example uses pure Python. Extra dependencies and compiled extensions can require additional build tools.
