# Restablecer la rama local master para que coincida con el remoto

En este paso, harás que tu `master` local coincida con `origin/master` y conservarás una referencia aparte a tu propio commit. Trabaja únicamente en este repositorio desechable.

## Comprobar el objetivo

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Confirma que ambas direcciones sean `../remote.git` y que la rama actual sea `master`. Detente si hay cambios en archivos. Una rama de respaldo protege únicamente el trabajo confirmado en commits.

```bash
git fetch origin
git --no-pager log --oneline origin/master..master
git --no-pager log --oneline master..origin/master
git branch saved-local
```

La rama local contiene `Keep a local idea`. El lado remoto contiene `Added file2.txt` y `Added file1.txt`. Ahora la rama `saved-local` conserva la punta local. En un proyecto compartido, considera hacer merge o rebase si quieres combinar ambas líneas de trabajo.

## Coincidir con la instantánea obtenida

Un restablecimiento forzado descarta los cambios preparados y sin preparar en las rutas rastreadas. También puede eliminar archivos no rastreados que estorben. Haz una copia de seguridad del trabajo valioso antes de usarlo.

```bash
git reset --hard origin/master
git rev-list --left-right --count master...origin/master
git status --short
git --no-pager show saved-local:idea.txt
```

Ambos conteos deberían ser `0`. El estado no debería mostrar archivos modificados. `idea.txt` ya no está en el árbol de trabajo, pero el último comando todavía muestra `local idea` desde el commit guardado. No hizo falta hacer push.
