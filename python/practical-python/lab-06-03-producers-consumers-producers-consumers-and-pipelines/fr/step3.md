# Exercice 6.8 : Configuration d'un pipeline simple

Voyons cette idée de pipeline en action. Écrivez la fonction suivante :

```python
>>> def filematch(lines, substr):
        for line in lines:
            if substr in line:
                yield line

>>>
```

Cette fonction est presque exactement la même que le premier exemple de générateur de l'exercice précédent, sauf qu'elle n'ouvre plus un fichier - elle opère simplement sur une séquence de lignes passée en argument. Maintenant, essayez ceci :

```python
>>> from follow import follow
>>> lines = follow('stocklog.csv')
>>> goog = filematch(lines, 'GOOG')
>>> for line in goog:
        print(line)

... wait for output ...
```

Il peut prendre un certain temps pour que la sortie apparaisse, mais finalement vous devriez voir quelques lignes contenant des données pour GOOG.

Note : Ces exercices doivent être exécutés simultanément sur deux terminaux distincts.
