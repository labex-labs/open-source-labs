# Afficher les commits par auteur

Dans cette étape, vous trouverez les deux commits écrits par Hang et enregistrerez leurs sujets en dehors du dépôt.

```bash
cd /home/labex/project/git-playground
git --no-pager log --format='%an | %cn | %s'
```

Les champs sont l’auteur, le validateur du commit et le sujet. Repérez les deux lignes où `Hang` a écrit la modification, mais où `Practice Author` l’a enregistrée. Le commit initial a un autre auteur.

## Filtrer par auteur

```bash
git --no-pager log --author="Hang" --oneline
git --no-pager log --committer="Hang" --oneline
```

La première commande doit afficher deux lignes et la seconde aucune. Le filtre d’auteur recherche un motif dans l’identité de l’auteur. Un nom courant peut correspondre à plusieurs personnes ; utilisez donc un motif plus précis si nécessaire.

## Enregistrer un rapport

```bash
git log --author='<hang@example[.]com>' --format='%s' > ../hang-subjects.txt
cat ../hang-subjects.txt
```

Les crochets autour du point le rendent littéral dans le motif. Les chevrons limitent la correspondance à l’adresse e-mail. Vérifiez que le sujet le plus récent apparaît en premier.

```text
Added file2.txt
Added file1.txt
```
