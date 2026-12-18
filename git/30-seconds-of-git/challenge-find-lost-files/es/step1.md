# Encontrar archivos perdidos

Mientras trabajabas en un proyecto del repositorio `git-playground`, has notado que faltan algunos archivos. No sabes cuándo se eliminaron ni cómo recuperarlos. Tu tarea es usar Git para encontrar los archivos y commits perdidos del repositorio.

## Tareas

1. Entra en el directorio del repositorio y configura el nombre y el correo electrónico que usará Git en los commits.
2. Crea una rama llamada `one-branch` y cambia a ella. Elimina `file2.txt` y crea un commit con el mensaje "Remove file2".
3. Vuelve a la rama `master` y elimina la rama `one-branch`.
4. Busca los archivos y commits perdidos.
5. Examina el directorio `.git/lost-found` para ver si se ha recuperado algún archivo.
6. Si encuentras archivos, revisa su contenido para comprobar si son los que faltaban.

Al ejecutar `ls .git/lost-found` se obtiene el siguiente resultado.

```shell
commit
```
