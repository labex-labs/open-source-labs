# Realizar un rebase interactivo

En este paso, combinarás los dos commits más recientes de una rama privada. Realiza esta reescritura únicamente en el repositorio preparado.

## Revisar el punto de partida

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
git branch before-squash
```

Comprueba que los asuntos de los dos commits más recientes sean `Added file2.txt` y `Added file1.txt`, en ese orden. Detente si el estado muestra cambios. La rama `before-squash` conserva los commits originales.

## Preparar el rebase

El comando interactivo `git rebase -i HEAD~2` enumera primero el commit más antiguo. La primera línea debe conservar `pick`. Cambia la acción de la segunda línea a `squash` para combinar ese commit con el anterior. Git abrirá entonces un editor de mensajes.

El siguiente comando realiza esas dos acciones del editor para este historial concreto mediante GNU `sed`. Ejecútalo una sola vez. Cambia la segunda acción y establece el asunto combinado.

```bash
GIT_SEQUENCE_EDITOR="sed -i '2s/^pick /squash /'" GIT_EDITOR="sed -i -e '1c Added file1.txt and file2.txt' -e '2,\$d'" git rebase -i HEAD~2
```

Si Git se detiene por un conflicto, inspecciona `git status`. Después de resolverlo y preparar los archivos afectados, usa `git rebase --continue`. Para abandonar un rebase en curso, usa `git rebase --abort`.

## Comparar los resultados

```bash
git --no-pager log --oneline
git --no-pager show --name-only --format=%s HEAD
git --no-pager diff before-squash HEAD
```

Deberías ver solo dos commits, con `Added file1.txt and file2.txt` encima de `Start guide`. Ambos nombres de archivo deberían aparecer bajo el nuevo asunto. El último comando no debería mostrar diferencias. Reescribir cambia los ID de los commits, así que coordínate con quienes colaboran contigo antes de reescribir ramas compartidas.
