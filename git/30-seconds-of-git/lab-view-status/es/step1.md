# Ver el estado actual

En este paso, leerás la rama actual y el estado de los archivos; después verás cómo la preparación de cambios modifica el informe.

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

Busca `master` en la salida larga. En el formato corto, antes de `README.md` debe aparecer un espacio y `M`, y antes de `notes.txt`, dos signos de interrogación. La primera columna describe el índice respecto al commit actual. La segunda describe el árbol de trabajo respecto al índice. El par `??` marca una ruta nueva no rastreada.

## Comparar las dos columnas

Prepara solo el archivo rastreado y luego añade otra línea a la copia de trabajo.

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

Busca `MM README.md`. La diferencia preparada muestra `hello,labex`. La diferencia sin preparar muestra `local draft`. El archivo no rastreado no aparece en ninguna de las dos diferencias.

## Guardar el estado actual

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

El archivo queda fuera del repositorio, así que no añade una entrada a su propio informe. Deja los cambios tal como están y compara las dos líneas.

```text
MM README.md
?? notes.txt
```
