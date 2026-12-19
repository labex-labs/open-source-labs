# Actualizar una rama remota después de reescribir el historial

En este paso, sustituirás el último commit de un remoto de práctica aislado. Usa este procedimiento solo en una rama privada cuya reescritura haya sido acordada. Para un historial compartido, es preferible añadir un commit correctivo.

## Identificar la punta remota esperada

```bash
cd /home/labex/project/git-playground
git remote -v
git status --short --branch
```

Comprueba que el remoto sea `../remote.git`, que la rama actual sea `master` y que no haya cambios en archivos. Detente si algo no coincide. Este ejercicio no usa ninguna cuenta de alojamiento.

```bash
git fetch origin
expected=$(git rev-parse origin/master)
git --no-pager log -1 --oneline "$expected"
git branch before-amend
```

Confirma que el asunto más reciente sea `Added file2.txt`. Mantén abierta esta terminal. La variable `expected` contiene el ID exacto del commit que revisaste.

## Reescribir el asunto

```bash
git commit --amend -qm "Update file2.txt"
git --no-pager log --oneline --left-right origin/master...master
git --no-pager diff origin/master master
```

Debería aparecer un commit distinto a cada lado y no debería haber diferencias en los archivos. Un push normal rechazaría esta actualización que no es de avance rápido.

## Hacer push con una protección explícita

La protección exige que la rama remota siga en el ID que revisaste. Si falla, detente e inspecciona los otros cambios. No sustituyas el valor esperado ni fuerces el push solo para superar el rechazo.

```bash
git push --force-with-lease=refs/heads/master:"$expected" origin HEAD:refs/heads/master
git --git-dir=../remote.git --no-pager log -1 --oneline master
git --no-pager log -1 --oneline before-amend
```

En el remoto, espera `Update file2.txt`; en la copia de respaldo, `Added file2.txt`. La protección detecta si la punta cambió. No determina si reescribir el historial es apropiado para quienes colaboran contigo.
