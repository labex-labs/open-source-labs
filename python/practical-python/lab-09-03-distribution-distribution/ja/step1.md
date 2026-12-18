# setup.py ファイルを作成する

この手順では、提供されたファイルから小さなパッケージを準備します。この演習では、既存プロジェクトの `setup.py` を使う方法を扱います。新しい Lab ワークスペースを使用してください。ファイルをコピーする前に、`porty-app` ディレクトリがすでに存在しないか確認します。

```bash
cd ~/project
ls
```

同じ名前のプロジェクトがすでにある場合は、続ける前に保全してください。新しいワークスペースでは、Python モジュールを `porty` の下にまとめ、データファイルは親ディレクトリに置きます。

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

このファイルを `~/project/porty-app/setup.py` として保存します。パッケージ検索機能は、現在のプロジェクト内にある `porty` などのパッケージを探します。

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
