# Encontrar archivos perdidos

Mientras trabajabas en un proyecto del repositorio `git-playground`, has notado que faltan algunos archivos. No sabes cuándo se eliminaron ni cómo recuperarlos. Tu tarea es usar Git para encontrar los archivos y commits perdidos del repositorio.

1. Clona el repositorio `git-playground`.

```shell
git clone https://github.com/labex-labs/git-playground.git
```

2. Entra en el directorio del repositorio y configura el nombre y el correo electrónico que usará Git en los commits.

```shell
cd git-playground
git config --global user.name "your-username"
git config --global user.email "your-email"
```

3. Crea una rama llamada `one-branch` y cambia a ella. Elimina `file2.txt` y crea un commit con el mensaje "Remove file2".

```shell
git checkout -b one-branch
git rm file2.txt
git commit -m "Remove file2"
```

4. Vuelve a la rama `master` y elimina la rama `one-branch`.

```shell
git checkout master
git branch -D one-branch
```

5. Ejecuta `git fsck --lost-found` para buscar los archivos y commits perdidos.

```shell
git fsck --lost-found
```

6. Examina el directorio `.git/lost-found` para ver si se ha recuperado algún archivo.

```shell
ls .git/lost-found
```

7. Si encuentras archivos, revisa su contenido para comprobar si son los que faltaban.

Al ejecutar `ls .git/lost-found` se obtiene el siguiente resultado.

```shell
commit
```
