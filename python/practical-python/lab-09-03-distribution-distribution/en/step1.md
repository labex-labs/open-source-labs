# Creating a setup.py file

In this step, you will prepare a small package from the supplied files. This exercise uses the existing project's `setup.py` workflow. Use a fresh lab workspace. Check for an existing `porty-app` directory before copying files.

```bash
cd ~/project
ls
```

If you already have a project with this name, preserve it before continuing. In a fresh workspace, group the Python modules under `porty` and keep the data files in the parent directory.

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

Save this file as `~/project/porty-app/setup.py`. The package finder looks for packages such as `porty` in the current project.

```python
# setup.py
import setuptools

setuptools.setup(
    name="porty",
    version="0.0.1",
    author="Your Name",
    author_email="you@example.com",
    description="Practical Python Code",
    packages=setuptools.find_packages(),
)
```
