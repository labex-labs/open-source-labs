# Создание исходного дистрибутива

На этом шаге соберите исходный архив с помощью интерпретатора Python 3 из лабораторной среды и проверьте, какие файлы в него входят.

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

В префиксе `porty-0.0.1` найдите `portfolio.csv`, `prices.csv`, `setup.py` и `porty/stock.py`. Если CSV-файла нет, проверьте его расположение и написание имени `MANIFEST.in`, затем пересоберите архив.
