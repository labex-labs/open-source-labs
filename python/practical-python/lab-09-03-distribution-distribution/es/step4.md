# Instalando tu código

En este paso instalarás el archivo en un entorno virtual dedicado. La imagen del laboratorio ya incluye `pip` y las herramientas de compilación. Usa `--without-pip` para omitir la instalación inicial de pip y `--system-site-packages` para que el entorno pueda usar las herramientas instaladas en el sistema.

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

La instalación utiliza el archivo local y las herramientas de compilación existentes. Comprueba que `porty-0.0.1` se haya instalado correctamente. Si no encuentras el archivo, vuelve al paso de compilación.
