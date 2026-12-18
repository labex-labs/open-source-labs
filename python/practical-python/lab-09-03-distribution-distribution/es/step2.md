# Creando MANIFEST.in

En este paso incluirás dos archivos CSV en el archivo de código fuente. Crea `MANIFEST.in` junto a `setup.py` en `~/project/porty-app` y guarda esta línea.

```text
include *.csv
```

Este patrón incluye los archivos CSV que están en la raíz del proyecto en la distribución de código fuente. No los instala como módulos de Python importables.
