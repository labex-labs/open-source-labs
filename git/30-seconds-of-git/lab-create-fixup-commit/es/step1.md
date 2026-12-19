# Crear un commit fixup

En este paso, incorporarás `hello.txt` al cambio que introdujo `file1.txt`. Trabaja únicamente con este historial privado de práctica. Reescribir commits ya publicados puede causar problemas a quienes colaboran contigo.

## Localizar el commit de destino

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

El asunto más reciente debería ser `Added file2.txt`, seguido de `Added file1.txt` y `Start guide`. El estado debería estar limpio. El destino es actualmente `HEAD^`. Anota su ID antes de crear otro commit.

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

Continúa en la misma terminal únicamente si el asunto es `Added file1.txt`.

## Crear el fixup

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

El asunto más reciente debería ser `fixup! Added file1.txt`. El commit original no ha cambiado. El nuevo commit indica a cuál debe incorporarse la corrección.

## Incorporar la corrección al commit de destino

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

El rebase comienza después del padre del destino, por lo que incluye el destino. Autosquash coloca el fixup junto a ese commit. El editor de secuencia acepta sin cambios el plan propuesto. Comprueba que `file1.txt` y `hello.txt` estén juntos bajo `Added file1.txt`. La punta todavía añade `file2.txt`. La diferencia final debería estar vacía porque el contenido combinado de los archivos no cambió.
