# Creating MANIFEST.in

In this step, you will include two CSV files in the source archive. Create `MANIFEST.in` beside `setup.py` in `~/project/porty-app` and save this line.

```text
include *.csv
```

This pattern includes the CSV files at the project root in the source distribution. It does not install them as importable Python modules.
