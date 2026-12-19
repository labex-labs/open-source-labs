# Afficher l’état actuel

Dans cette étape, vous allez lire la branche actuelle et l’état des fichiers, puis observer comment l’indexation modifie le rapport.

```bash
cd /home/labex/project/git-playground
git status
git status --short
```

Repérez `master` dans la sortie longue. La forme courte doit afficher un espace puis `M` devant `README.md`, ainsi que deux points d’interrogation devant `notes.txt`. La première colonne décrit l’index par rapport au commit actuel. La seconde décrit l’arborescence de travail par rapport à l’index. La paire `??` indique un nouveau chemin non suivi.

## Comparer les deux colonnes

Indexez uniquement le fichier suivi, puis ajoutez une autre ligne à la copie de travail.

```bash
git add README.md
printf 'local draft\n' >> README.md
git status --short
git --no-pager diff --cached
git --no-pager diff
```

Repérez `MM README.md`. Le diff indexé montre `hello,labex`. Le diff non indexé montre `local draft`. Le fichier non suivi n’apparaît dans aucun des deux diffs.

## Enregistrer l’état actuel

```bash
git status --porcelain=v1 > ../status.txt
cat ../status.txt
```

Le fichier se trouve en dehors du dépôt ; il ne s’ajoute donc pas à son propre rapport. Laissez les modifications en place et comparez les deux lignes.

```text
MM README.md
?? notes.txt
```
