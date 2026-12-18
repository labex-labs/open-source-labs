# Ejercicio 9.5: Crear un paquete

En este paso revisarás tu paquete como si fueras a entregárselo a un compañero. Compara la estructura de `porty-app/` con los pasos anteriores. ¿Dónde deben estar `setup.py` y `MANIFEST.in` con respecto a `porty/`?

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

Espera la versión `0.0.1`. Identifica en `dist/` el archivo que compartirías. También pueden aparecer artefactos de compilación como `porty.egg-info`.
