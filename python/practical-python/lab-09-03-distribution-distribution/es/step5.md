# Comentario

En este paso comprobarás la copia instalada desde fuera del árbol de fuentes. De lo contrario, Python podría encontrar primero la carpeta local.

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

Busca una ruta dentro de `porty-env` que termine en `porty/stock.py`. Este ejemplo usa Python puro. Las dependencias adicionales y las extensiones compiladas pueden requerir otras herramientas de compilación.
