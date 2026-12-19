# Supprimer un fichier non suivi

Dans cette étape, vous allez supprimer un fichier non suivi après avoir vérifié précisément ce que Git prévoit d’effacer.

```bash
cd /home/labex/project/git-playground
git status --short
cat new-file.txt notes.txt
```

Les deux points d’interrogation devant chaque chemin indiquent que le fichier n’est pas suivi. Le premier contient `temporary`. Conservez le second fichier, qui contient `keep this`.

## Prévisualiser le nettoyage

```bash
git clean -n -- new-file.txt
```

Vérifiez la présence de `Would remove new-file.txt`. Arrêtez-vous si autre chose apparaît. L’option `-n` ne fait que prévisualiser la suppression. Dans vos propres projets, sauvegardez d’abord tout travail non suivi auquel vous tenez. Git ne peut pas restaurer un fichier qu’il n’a jamais enregistré.

## Supprimer uniquement le fichier de pratique

Exécutez la commande suivante uniquement dans le répertoire préparé, avec le même chemin que lors de la prévisualisation.

```bash
git clean -f -- new-file.txt
git status --short
cat notes.txt
```

L’option `-f` autorise la suppression. Vous devez voir `?? notes.txt` et le texte `keep this`. Le chemin après `--` a limité l’opération. Un nettoyage sans restriction pourrait également supprimer d’autres fichiers non suivis.
