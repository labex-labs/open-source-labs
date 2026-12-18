# Создание файла setup.py

На этом шаге подготовьте небольшой пакет из предоставленных файлов. В упражнении используется существующий сценарий сборки с `setup.py`. Работайте в новой лабораторной среде. Перед копированием проверьте, нет ли каталога `porty-app`.

```bash
cd ~/project
ls
```

Если проект с таким именем уже существует, сохраните его, прежде чем продолжить. В чистой среде поместите модули Python в каталог `porty`, а файлы данных оставьте в родительском каталоге.

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

Сохраните этот файл как `~/project/porty-app/setup.py`. Механизм поиска пакетов обнаруживает такие пакеты, как `porty`, в текущем проекте.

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
