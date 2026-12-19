# Combinar una rama y crear un commit de merge

En este paso, harás un cambio en una rama de funcionalidad y la integrarás en `master`. El repositorio preparado contiene un solo commit.

## Crear la rama de funcionalidad

```bash
cd /home/labex/project/git-playground
git switch -c feature-branch
printf 'New line\n' >> README.md
git add README.md
git commit -qm "Add new line to README.md"
git --no-pager log --oneline --decorate
```

Busca `feature-branch` en el nuevo commit. La rama `master` todavía apunta a su padre. Un merge normal podría adelantar `master` directamente hasta la punta de la rama de funcionalidad. Esto se llama avance rápido.

## Crear un commit de merge

```bash
git switch master
git merge --no-ff feature-branch -m "Merge feature-branch"
git --no-pager log --graph --oneline --decorate
git --no-pager show -s --format='%P' HEAD
cat README.md
```

La opción `--no-ff` solicita un commit de merge aunque sea posible un avance rápido. Busca dos ID de padre en una misma línea. El primero es la antigua punta de `master` y el segundo, la punta de `feature-branch`. La última línea del archivo debe ser `New line`.

```bash
git --no-pager diff HEAD^1 HEAD -- README.md
git --no-pager diff HEAD^2 HEAD -- README.md
```

La primera diferencia muestra la línea añadida. La segunda debería estar vacía porque el archivo combinado coincide con la versión de la rama de funcionalidad.
