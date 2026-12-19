# Créer un commit de correction

Dans cette étape, vous ajouterez `hello.txt` à la modification qui a introduit `file1.txt`. Utilisez uniquement cet historique privé de pratique. Réécrire des commits déjà publiés peut perturber les autres contributeurs.

## Repérer le commit cible

```bash
cd /home/labex/project/git-playground
git --no-pager log -3 --oneline
git status --short
```

Le sujet le plus récent doit être `Added file2.txt`, suivi de `Added file1.txt` puis de `Start guide`. Le statut doit être vide. Le commit cible est actuellement `HEAD^`. Notez son identifiant avant de créer un autre commit.

```bash
target=$(git rev-parse HEAD^)
git --no-pager show -s --format='%h %s' "$target"
```

Continuez dans le même terminal uniquement si le sujet affiché est `Added file1.txt`.

## Créer le commit de correction

```bash
printf 'hello,world\n' > hello.txt
git add hello.txt
git commit --fixup="$target"
git --no-pager log -3 --oneline
```

Le sujet le plus récent doit être `fixup! Added file1.txt`. Le commit d’origine n’a pas encore changé. Le nouveau commit indique où la correction doit être intégrée.

## Intégrer la correction au commit cible

```bash
git branch before-fixup
GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash "$target^"
git --no-pager log -3 --oneline
git --no-pager show --name-only --format=%s HEAD^
git --no-pager diff before-fixup HEAD
```

Le rebase repart du parent du commit cible et inclut donc ce commit. Autosquash place le correctif juste après lui. L’éditeur de séquence accepte le plan proposé sans le modifier. Vérifiez que `file1.txt` et `hello.txt` apparaissent ensemble sous `Added file1.txt`. Le sommet conserve l’ajout de `file2.txt`. La dernière comparaison doit être vide, car le contenu final des fichiers n’a pas changé.
