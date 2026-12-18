# Creando una distribución de código fuente

En este paso crearás el archivo de código fuente con el intérprete de Python 3 del laboratorio e inspeccionarás los archivos que contiene.

```bash
cd ~/project/porty-app
python3 setup.py sdist
tar -tzf dist/porty-0.0.1.tar.gz
```

Busca `portfolio.csv`, `prices.csv`, `setup.py` y `porty/stock.py` bajo el prefijo `porty-0.0.1`. Si falta un CSV, comprueba su ubicación y la escritura de `MANIFEST.in` y vuelve a crear el archivo.
