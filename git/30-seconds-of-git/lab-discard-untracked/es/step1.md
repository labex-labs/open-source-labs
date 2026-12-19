# Descartar cambios no rastreados

En este paso, eliminarás un archivo no rastreado después de comprobar exactamente qué planea borrar Git.

```bash
cd /home/labex/project/git-playground
git status --short
cat new-file.txt notes.txt
```

Los dos signos de interrogación junto a cada ruta indican que el archivo no está rastreado. El primer archivo contiene `temporary`. Conserva el segundo, que contiene `keep this`.

## Previsualizar la limpieza

```bash
git clean -n -- new-file.txt
```

Busca `Would remove new-file.txt`. Detente si aparece cualquier otra cosa. La opción `-n` solo previsualiza la eliminación. En tus propios proyectos, haz antes una copia de seguridad de cualquier trabajo no rastreado que quieras conservar. Git no puede restaurar un archivo que nunca ha guardado.

## Eliminar solo el archivo de práctica

Ejecuta el siguiente comando únicamente en el directorio preparado y usando la misma ruta que previsualizaste.

```bash
git clean -f -- new-file.txt
git status --short
cat notes.txt
```

La opción `-f` permite la eliminación. Deberías ver `?? notes.txt` y el texto `keep this`. La ruta después de `--` limitó la operación. Una limpieza sin restricciones también podría eliminar otros archivos no rastreados.
