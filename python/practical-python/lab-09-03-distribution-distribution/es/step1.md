# Creando un archivo setup.py

En este paso prepararás un paquete pequeño a partir de los archivos proporcionados. El ejercicio usa el flujo de trabajo existente del proyecto con `setup.py`. Trabaja en un espacio de laboratorio nuevo. Antes de copiar archivos, comprueba si ya existe un directorio `porty-app`.

```bash
cd ~/project
ls
```

Si ya tienes un proyecto con ese nombre, consérvalo antes de continuar. En un espacio nuevo, agrupa los módulos de Python bajo `porty` y deja los archivos de datos en el directorio superior.

```bash
mkdir -p porty-app/porty
cp __init__.py fileparse.py follow.py pcost.py portfolio.py report.py stock.py tableformat.py ticker.py typedproperty.py porty-app/porty/
cp portfolio.csv prices.csv README.txt porty-app/
cd porty-app
```

Guarda este archivo como `~/project/porty-app/setup.py`. El buscador de paquetes localiza paquetes como `porty` en el proyecto actual.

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
