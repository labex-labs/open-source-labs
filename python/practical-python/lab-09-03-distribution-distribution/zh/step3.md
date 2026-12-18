# 创建源代码发行版

本步骤将使用实验提供的 Python 3 解释器构建源代码归档，并检查其中包含的文件。

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

在 `porty-0.0.1` 前缀下查找 `portfolio.csv`、`prices.csv`、`setup.py` 和 `porty/stock.py`。如果缺少 CSV 文件，请检查文件位置和 `MANIFEST.in` 的拼写，然后重新构建。
